From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nextcloud34 & package updates
Date: Thu, 02 Jul 2026 15:33:24 +0000
Message-ID: <536719.c4867481884@nixpkgs.nixlore.dev>
In-Reply-To: <536719@nixpkgs.nixlore.dev>
References: <536719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536719#issuecomment-4867481884
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bartoostveen I think that addresses your asks?

Not really, and I agree with @diogotcorreia here, my commit order was with the HEAD on top for both code blocks in my review, and you committed it in reverse, making the init commit for nextcloud 34 not build, which may cause confusion in the future, for instance if bisecting is needed (for something related).
