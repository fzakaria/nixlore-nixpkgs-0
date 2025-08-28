From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Thu, 28 Aug 2025 11:08:18 +0000
Message-ID: <434941.c3233051920@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3233051920
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. The idea is, precisely, build Emacs with no graphical dependencies besides good old terminal.
This `noGui` flag is a generalization of `emacs-nox` flavor, given that Emacs supports other window toolkits (MS Windows, Mac and even BeOS), and arguably no one expects to, say, run emacs-nox in Haiku and ends with a graphical interface.
