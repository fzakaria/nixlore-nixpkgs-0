From: "mokurin000" <mokurin000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waylyrics: 0.3.21 -> 0.4.6
Date: Fri, 04 Sep 2026 02:17:18 +0000
Message-ID: <523964.c5534727856@nixpkgs.nixlore.dev>
In-Reply-To: <523964@nixpkgs.nixlore.dev>
References: <523964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523964#issuecomment-5534727856
X-GitHub-Login: mokurin000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa The layer-shell workaround issue has been fixed in 0.4.3, by removing the DT_NEEDED entry refers to libwayland-client.so, which caused that to be loaded before libgtk4-layer-shell.so.

r-ryantm should bump to 0.4.5, for working lyrics import.
