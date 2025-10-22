From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: convert boolean values
Date: Wed, 22 Oct 2025 14:19:43 +0000
Message-ID: <453583.c3432611135@nixpkgs.nixlore.dev>
In-Reply-To: <453583@nixpkgs.nixlore.dev>
References: <453583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453583#issuecomment-3432611135
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easier way to check if secureBoot is enabled is by running `mokutil --sb-state`.[^1] Thanks @dramforever for looking this up!

Related Matrix thread: https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$e2z87dZ_J56xxSdTufh9G7WulZvDoyJZV92Q7el5QXg?via=nixos.org&via=matrix.org&via=tchncs.de

(thanks RedHat too for paywalling that troubleshooting guide)

[^1]: https://access.redhat.com/articles/5337691
