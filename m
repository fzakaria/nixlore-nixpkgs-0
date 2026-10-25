From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] river-channel: 0.4.1 -> 0.5.2
Date: Sun, 25 Oct 2026 13:24:24 +0000
Message-ID: <578344.c6398202125@nixpkgs.nixlore.dev>
In-Reply-To: <578344@nixpkgs.nixlore.dev>
References: <578344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578344#issuecomment-6398202125
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah. The build error was mentioning an issue with Wayland scanner so I
was experimenting with moving it around and in the process I removed the
comment and forgot to add it back

On Sun, Oct 25, 2026 at 1:22 AM Andrew Benbow ***@***.***>
wrote:

> ***@***.**** requested changes on this pull request.
>
> Looks good, nice zig substitution. The only thing I'd like to see is
> keeping the wayland-scanner comment. @Atemu <https://github.com/Atemu>
> requested we insert this to signal that this is a slightly nonstandard
> build.
> ------------------------------
>
> In pkgs/by-name/ri/river-channel/package.nix
> <https://github.com/NixOS/nixpkgs/pull/578344#discussion_r4369885053>:
>
> > @@ -32,17 +33,16 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>
>    buildInputs = [
> -    # wayland-scanner must be placed in buildInputs in order for build to succeed
>
> Can we keep this comment?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/578344?email_source=notifications&email_token=A3QHV6I2IETNJ6ZHUHWACBD5VWL2RA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNRUGE4DGMJZGA42M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLDGN5XXIZLSL5RWY2LDNM#pullrequestreview-5641831909>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/A3QHV6NU7G4D5XAMPHZ7CH35VWL2RAVCNFSNUABDKJSXA33TNF2G64TZHM2DKNBSG4YTMO2JONZXKZJ3GYYDCNBRHAZDCNBUUF3AE>
> .
> Triage notifications, keep track of coding agent tasks and review pull
> requests on the go with GitHub Mobile for iOS
> <https://github.com/notifications/mobile/ios/A3QHV6KHHDNY5LJ5VT3SXN35VWL2RA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNRUGE4DGMJZGA42M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJKTGN5XXIZLSL5UW64Y>
> and Android
> <https://github.com/notifications/mobile/android/A3QHV6KYQRDPLSXOIKYEBKD5VWL2RA5CNFSNUABKM5UWIORPF5TWS5BNNB2WEL2QOVWGYUTFOF2WK43UKJSXM2LFO4XTKNRUGE4DGMJZGA42M4TFMFZW63VHNVSW45DJN5XKKZLWMVXHJLTGN5XXIZLSL5QW4ZDSN5UWI>.
> Download it today!
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
