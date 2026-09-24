From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Thu, 24 Sep 2026 12:43:19 +0000
Message-ID: <554125.c5814343058@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5814343058
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the kernel and driver in stable be pinned to a pair that
work/compile together? Otherwise stable isn't.

On Wed, Sep 23, 2026 at 7:09 PM Kiskae ***@***.***> wrote:

> *Kiskae* left a comment (NixOS/nixpkgs#554125)
> <https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5800275777>
>
> this issue exists for a month now, why no one makes the backport?
>
> I'm still new to NixOS and Nix so not me for sure, while I think you could
> check if there's a issue for updating Nvidia driver as a whole because it's
> why this issue exists when I used the manually select driver fix method. I
> later checked Nvidia's site to see if it was the same as the stable
> release, it was
>
> nope, this is the main issue for this, and there are no other PRs/issues,
> this was more of a question to maintainers @Kiskae
> <https://github.com/Kiskae> @edwtjo <https://github.com/edwtjo> one of
> them replied with the fix (that should be backported), and have not made a
> PR for a month now... for some reason?
>
> The reason I'm personally unlikely to backport nvidia drivers unless there
> are CVEs is because the libraries and kernel driver are very intertwined.
> So if we backport the driver then a user that is on stable suddenly gets
> errors after doing a nixos upgrade.
>
> And since you always have the option of using an older linux kernel or
> manually overriding the driver itself I personally err on the side of
> keeping nixos-stable stable.
>
> Solving this issue will require a method to keep the nvidia libraries
> stable, even if the underlying nixos generation has swapped to a newer
> driver.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/554125?email_source=notifications&email_token=AABNNK6K4WTJGTW2AFD75M35QQGVLA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKOBQGAZDONJXG432M4TFMFZW63VGNVQW45LBNSSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-5800275777>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABNNK54ZAEMHTYT6XVGXLD5QQGVLAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GUYTQNZWGIYDIOJRUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/AABNNK7U5I5DEMLT7SNUCAD5QQGVLA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKOBQGAZDONJXG432M4TFMFZW63VGNVQW45LBNSSWK5TFNZ2KUZTPN52GK4S7NFXXG>
> and Android
> <https://github.com/notifications/mobile/android/AABNNK7PVYQ3KUYEB6Z23X35QQGVLA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKOBQGAZDONJXG432M4TFMFZW63VGNVQW45LBNSSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>.
> Download it today!
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
>
