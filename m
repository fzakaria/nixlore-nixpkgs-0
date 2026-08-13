From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashd: init at v0.2.3
Date: Thu, 13 Aug 2026 19:52:12 +0000
Message-ID: <552110.c5285661834@nixpkgs.nixlore.dev>
In-Reply-To: <552110@nixpkgs.nixlore.dev>
References: <552110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552110#issuecomment-5285661834
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Side question: should I bundle in `shellcheck` since `bashd` is designed to work with it?

Probably... would it be enough to just add it to `PATH` in a wrapper and call it a day?
