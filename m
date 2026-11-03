From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.30.0
Date: Tue, 03 Nov 2026 10:02:55 +0000
Message-ID: <569116.c6600672596@nixpkgs.nixlore.dev>
In-Reply-To: <569116@nixpkgs.nixlore.dev>
References: <569116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569116#issuecomment-6600672596
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we now want to build with `--no_telemetry`?
At least according to this report: https://github.com/immich-app/immich/issues/30729 
Also see: https://github.com/microsoft/onnxruntime/blob/v1.30.0/docs/Privacy.md#private-builds
