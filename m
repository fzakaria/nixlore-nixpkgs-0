From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.30.0
Date: Fri, 06 Nov 2026 07:41:54 +0000
Message-ID: <569116.c6679862146@nixpkgs.nixlore.dev>
In-Reply-To: <569116@nixpkgs.nixlore.dev>
References: <569116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569116#issuecomment-6679862146
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we now want to build with `--no_telemetry`? At least according to this report: [immich-app/immich#30729](https://github.com/immich-app/immich/issues/30729) Also see: https://github.com/microsoft/onnxruntime/blob/v1.30.0/docs/Privacy.md#private-builds

FWIW I just filed PR #583875 to add the telemetry flag after I didn't find in my search for that cmake flag... and then found this PR. And now looking more closely I see there is this also #583276 which adds a similar flag, but slightly differently than how I did. Guess the maintainers can decide which PR they prefer it done in.
