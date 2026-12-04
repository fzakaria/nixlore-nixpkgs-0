From: "coyotoid" <coyotoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinycc: libtcc.pc contains unsubstituted output placeholders
Date: Fri, 04 Dec 2026 11:49:20 +0000
Message-ID: <595326.c7410606230@nixpkgs.nixlore.dev>
In-Reply-To: <595326@nixpkgs.nixlore.dev>
References: <595326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595326#issuecomment-7410606230
X-GitHub-Login: coyotoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I at least am not working on this, and don't know of anyone who is

On Fri, Dec 4, 2026, at 08:04, woeter69 wrote:
> *woeter69* left a comment (NixOS/nixpkgs#595326)
> <https://github.com/NixOS/nixpkgs/issues/595326#issuecomment-7409596116>
> Hello, I reproduced this issue on `2531bcf87`, and the main issue seems
> to be `makePkgconfigItem` only converts `out` placeholder and leaves
> `dev` and `lib` placeholders unresolved, I have a local fix based on
> Boost's existing pkg-config implementation which passes both TinyCC's
> existing tests and custom `libtcc` tests, are you or anyone else
> working on this?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/595326?email_source=notifications&email_token=BMSLPLBIE62JLFTPQZKYMLD54KK47A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTONBQHE2TSNRRGE3KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-7409596116>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/BMSLPLAYGJFTEDNVSHFVWHD54KK47AVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GY3DQNZSGAZTANRZUF3AE>.
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/BMSLPLHXKSBFK2REHYKJAGT54KK47A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTONBQHE2TSNRRGE3KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KUZTPN52GK4S7NFXXG>
> and Android
> <https://github.com/notifications/mobile/android/BMSLPLG54O63VPQRSF7FLDL54KK47A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTONBQHE2TSNRRGE3KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>.
> Download it today!
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
