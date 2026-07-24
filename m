From: "TwoUnderscorez" <TwoUnderscorez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama-cuda
Date: Fri, 24 Jul 2026 21:30:11 +0000
Message-ID: <545286.c5074605661@nixpkgs.nixlore.dev>
In-Reply-To: <545286@nixpkgs.nixlore.dev>
References: <545286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545286#issuecomment-5074605661
X-GitHub-Login: TwoUnderscorez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry, my bad. What is the proper way to get the latest Ollama on my system then?
Thanks for your help!

-------- Original Message --------
On Friday, 07/24/26 at 23:32 Sandro ***@***.***> wrote:

> SuperSandro2000 left a comment [(NixOS/nixpkgs#545286)](https://github.com/NixOS/nixpkgs/issues/545286#issuecomment-5074117942)
>
>> unstable-pkgs.ollama-cuda
>
> The failure is most likely in how you construct this package. It needs the CUDA from unstable, too. Please do not mix and match packages like that, it can be involved and can cause bugs like this.
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/issues/545286?email_source=notifications&email_token=AGBBPXTGGG5NHYY7V7VMMJ35GPBUVA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKMBXGQYTCNZZGQZKM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-5074117942), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AGBBPXQP2J2IGG2R5LE5DQ35GPBUVAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GQ4TOMBSG43DMMZTUF3AE).
> Triage notifications, keep track of coding agent tasks and review pull requests on the go with GitHub Mobile for [iOS](https://github.com/notifications/mobile/ios/AGBBPXSC73DDC4FZBLHZUHL5GPBUVA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKMBXGQYTCNZZGQZKM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KUZTPN52GK4S7NFXXG) and [Android](https://github.com/notifications/mobile/android/AGBBPXSLND4XC3IALYJGKHL5GPBUVA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTKMBXGQYTCNZZGQZKM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA). Download it today!
> You are receiving this because you authored the thread.Message ID: ***@***.***>
