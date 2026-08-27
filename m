From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gtklock: don't write config if empty
Date: Thu, 27 Aug 2026 01:41:01 +0000
Message-ID: <556882.c5433274055@nixpkgs.nixlore.dev>
In-Reply-To: <556882@nixpkgs.nixlore.dev>
References: <556882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556882#issuecomment-5433274055
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the second commit is a bit ugly but makes sure we don't get `config = { main = {}; }`
https://github.com/user-attachments/assets/021c6ba0-c3c4-4a01-915f-dcabcef85b3b
