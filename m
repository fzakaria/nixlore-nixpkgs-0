From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: use absolute path in thumbnailer files
Date: Thu, 16 Jul 2026 21:58:28 +0000
Message-ID: <480060.c4996970530@nixpkgs.nixlore.dev>
In-Reply-To: <480060@nixpkgs.nixlore.dev>
References: <480060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480060#issuecomment-4996970530
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken freecad, since the file is actually empty and so the substitute fails. I opened https://github.com/NixOS/nixpkgs/issues/542724 with some more context.
