From: "kaanreal" <kaanreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] henkan: init at 1.9.0
Date: Sat, 29 Aug 2026 20:51:18 +0000
Message-ID: <557821.c5464815486@nixpkgs.nixlore.dev>
In-Reply-To: <557821@nixpkgs.nixlore.dev>
References: <557821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557821#issuecomment-5464815486
X-GitHub-Login: kaanreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced the deprecated `appimageTools.extractType2` call with `appimageTools.extract`; this was the warning that caused x86_64 evaluation to abort.
