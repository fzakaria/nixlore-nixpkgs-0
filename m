From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yardstick: init at 0.17.0
Date: Mon, 16 Nov 2026 23:04:19 +0000
Message-ID: <588454.c6932038392@nixpkgs.nixlore.dev>
In-Reply-To: <588454@nixpkgs.nixlore.dev>
References: <588454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588454#issuecomment-6932038392
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idk I don’t what a good option here is

On what hand not provided is a bit annoying

On the other hand epoch is useless info

On Mon, Nov 16, 2026 at 3:02 PM Fabian Affolter ***@***.***>
wrote:

> *fabaff* left a comment (NixOS/nixpkgs#588454)
> <https://github.com/NixOS/nixpkgs/pull/588454#issuecomment-6932000879>
>
> If not set then BuildDate is empty.
>
> $ ./result/bin/yardstick version
> Application: yardstick
> Version:    0.17.0
> BuildDate:  [not provided]
> [...]
>
> I guess that we could ignore it as there will probably be no side-effect.
> At the other hand it doesn't harm to set and follow upstream's build
> process.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/588454?email_source=notifications&email_token=A3QHV6LAYL7MZPHA7GTA7W35ZOBRXA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMOJTGIYDAMBYG442M4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#issuecomment-6932000879>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6OBDUUA4N4XY44AJIL5ZOBRXAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GYZTSOJTGU4TIMZZUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6MWPAFODAFUOBGOSZ35ZOBRXA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMOJTGIYDAMBYG442M4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJKTGN5XXIZLSL5UW64Y>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6LM3FNIUO5FNLGBTLD5ZOBRXA5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTMOJTGIYDAMBYG442M4TFMFZW63VHMNXW23LFNZ2KKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI>.
> Download it today!
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
