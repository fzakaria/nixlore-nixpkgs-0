From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: 3.0.11 -> 4.0.3
Date: Sun, 15 Nov 2026 04:53:20 +0000
Message-ID: <587986.c6889410607@nixpkgs.nixlore.dev>
In-Reply-To: <587986@nixpkgs.nixlore.dev>
References: <587986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587986#issuecomment-6889410607
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey no problem at all. May the best PR win jkjk. But seriously I barely put
any work into this so no hard feelings at all.

On Sat, Nov 14, 2026 at 8:49 PM Jeremy Fleischman ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/by-name/sc/scantpaper/package.nix
> <https://github.com/NixOS/nixpkgs/pull/587986#discussion_r4577062743>:
>
> > +  # The upstream GUI test suite aborts in the Nix build sandbox.
> +  doCheck = false;
>
> I got the GUI tests passing over in #588469
> <https://github.com/NixOS/nixpkgs/pull/588469>.
>
> @evanwporter <https://github.com/evanwporter>, sorry for the duplicate PR
> and duplicate work. I did most of the investigation a few days ago before
> going camping and just got back online. I had put a good amount of effort
> into the work, and wanted to share it. I think there's some merit to the
> work I did, which in addition to getting the tests passing also drops some
> now-unneeded deps, and some other misc cleanup.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/587986?email_source=notifications&email_token=A3QHV6OX6KIDSU2F4OPERD35ZEYV3A5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKOJQHEYTINZXG43KM4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#discussion_r4577062743>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6N7GSO6JKHMI7WM5U35ZEYV3AVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GYZTQNRUHE3TENBTUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6KHLPFNWORJLYWOD2T5ZEYV3A5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKOJQHEYTINZXG43KM4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJKTGN5XXIZLSL5UW64Y>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6OUN6NXU5RKGNADNYL5ZEYV3A5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKOJQHEYTINZXG43KM4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI>.
> Download it today!
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
