From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: mark insecure
Date: Sun, 21 Jun 2026 20:45:40 +0000
Message-ID: <533963.c4763240401@nixpkgs.nixlore.dev>
In-Reply-To: <533963@nixpkgs.nixlore.dev>
References: <533963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533963#issuecomment-4763240401
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sqlite backend didn't exist initially and was very immature for a very long time. Upstream is working on an automated migration solution for Eventually(tm), but this is not something we can just flip right now.
