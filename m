From: "sjcobb2022" <sjcobb2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgactive: add broken package meta
Date: Thu, 19 Nov 2026 08:10:50 +0000
Message-ID: <590143.c7003501490@nixpkgs.nixlore.dev>
In-Reply-To: <590143@nixpkgs.nixlore.dev>
References: <590143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590143#issuecomment-7003501490
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I should note that the specific case will always be true as there is no backport policy for versioning in pgctive. Therefore 2.1.9 and lower will always be broken on pg19
