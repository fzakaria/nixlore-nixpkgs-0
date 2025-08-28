From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMavenPackage: use generate-cacerts.pl to populate trust store
Date: Thu, 28 Aug 2025 20:49:03 +0000
Message-ID: <437528.c3234896101@nixpkgs.nixlore.dev>
In-Reply-To: <437528@nixpkgs.nixlore.dev>
References: <437528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437528#issuecomment-3234896101
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can also confirm that this PR fixes my problem (validated by building `keycloak.plugins.keycloak-restrict-client-auth`) without a `mvnHash`
