From: "blackxored" <blackxored@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amphetype
Date: Fri, 12 Jun 2026 10:04:33 +0000
Message-ID: <528569.c4689980605@nixpkgs.nixlore.dev>
In-Reply-To: <528569@nixpkgs.nixlore.dev>
References: <528569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528569#issuecomment-4689980605
X-GitHub-Login: blackxored
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You’re right. Considering this doesn’t feel maintained anymore, I wouldn’t oppose if we just removed Darwin as a platform.

-------- Original Message --------
On Thursday, 06/11/26 at 23:29 Keanu Ashwell ***@***.***> wrote:

> kashw2 left a comment [(NixOS/nixpkgs#528569)](https://github.com/NixOS/nixpkgs/issues/528569#issuecomment-4688085898)
>
> Has this ever worked on Darwin? qtwayland in the build inputs is specifically linux only so if it has a hard dependency on that then it'll never work. The author states that they haven't performed testing on darwin and there's no concrete evidence directly from the author that it works on darwin
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/issues/528569?email_source=notifications&email_token=AABARPFVVFVAS5YA3BLW4GT47OPMZA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINRYHAYDQNJYHE4KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-4688085898), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AABARPC53NPX6Z6TW25BSBT47OPMZAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GQ2TSOJZHEZTQNBYUF3AE).
> Triage notifications, keep track of coding agent tasks and review pull requests on the go with GitHub Mobile for [iOS](https://github.com/notifications/mobile/ios/AABARPFQCUSKP54WOESWNGT47OPMZA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINRYHAYDQNJYHE4KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2KUZTPN52GK4S7NFXXG) and [Android](https://github.com/notifications/mobile/android/AABARPDG5CBU6RFP5WILNUL47OPMZA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINRYHAYDQNJYHE4KM4TFMFZW63VGMF2XI2DPOKSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA). Download it today!
> You are receiving this because you authored the thread.Message ID: ***@***.***>
