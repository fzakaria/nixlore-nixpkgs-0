From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Fri, 25 Sep 2026 16:28:22 +0000
Message-ID: <554125.c5835812901@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5835812901
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generation would be fine - it's the activation that fails (but not boot). Wheras as it stands you can't, actually, build/install the nvidia that's at the head of 26.05 without overriding a package.

On Fri, 25 Sept 2026, 16:19 Kiskae, ***@***.***> wrote:

> *Kiskae* left a comment (NixOS/nixpkgs#554125)
> <https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5834834344>
>
> Sure, but why isn't the nvidia version pinned by nixos the one that
> matches the kernel?
>
> Because that would still break. Kernel updates to 7.2 -> requires new
> Nvidia driver -> switch-to-configuration -> now the user space drivers no
> longer match the old kernel module that is still in use.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/554125?email_source=notifications&email_token=AABNNK7KSQ2BEYF7G6SH52D5Q2EH7A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKOBTGQ4DGNBTGQ2KM4TFMFZW63VGNVQW45LBNSSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-5834834344>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABNNKZKQ7O62OKMMIO77RT5Q2EH7AVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GUYTQNZWGIYDIOJRUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/AABNNK44YVF6IMZO4JXBQG35Q2EH7A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKOBTGQ4DGNBTGQ2KM4TFMFZW63VGNVQW45LBNSSWK5TFNZ2KUZTPN52GK4S7NFXXG>
> and Android
> <https://github.com/notifications/mobile/android/AABNNK6MSR6J3UZQ6KTFDHL5Q2EH7A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKOBTGQ4DGNBTGQ2KM4TFMFZW63VGNVQW45LBNSSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>.
> Download it today!
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
>
