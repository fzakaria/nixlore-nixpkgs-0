From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.containers: generated registries.conf uses deprecated v1 format, incompatible with Buildah 1.44
Date: Fri, 17 Jul 2026 14:30:31 +0000
Message-ID: <541378.c5004318195@nixpkgs.nixlore.dev>
In-Reply-To: <541378@nixpkgs.nixlore.dev>
References: <541378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541378#issuecomment-5004318195
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skopeo v1.23.0 emits an identical error, very possibly coming from the same shared library that buildah uses, but I haven't checked that.
