From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minio: drop, minio-client: mark with knownVulnerabilities
Date: Fri, 16 Oct 2026 08:42:34 +0000
Message-ID: <572974.c6211628871@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974#issuecomment-6211628871
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem with the gitea minio options is the name: https://github.com/NixOS/nixpkgs/issues/490996#issuecomment-6109021502

(They do use [minio-go](https://github.com/minio/minio-go/) under the hood but that seems still maintained so that shouldn't be a problem. Related: https://github.com/go-gitea/gitea/issues/36097)

I really don't like the current option name (tbh. it should at least end in `File`) but i don't think deviating from upstream would be a good idea and changing it now just a bit just to change it completely once gitea hopefully generalizes the naming also seems not like a great idea.

I opted to propose to change the description so that it is maybe at least a bit more discoverable.
