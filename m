From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Tue, 03 Nov 2026 20:55:33 +0000
Message-ID: <561044.c6615211644@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6615211644
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunate bug :( so as I understand, the upstream recomendation is going to be to upgrade to v3 first since they've backported the fix to that branch. 

We should definitely document this workaround for folks that would end up upgrading zitadel from v2 -> v4 when this PR gets merged.
