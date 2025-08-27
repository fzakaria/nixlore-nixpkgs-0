From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 09:32:48 +0000
Message-ID: <437382.c3227478695@nixpkgs.nixlore.dev>
In-Reply-To: <437382@nixpkgs.nixlore.dev>
References: <437382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437382#issuecomment-3227478695
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarted the tests since 4acde7282a63863a21f297da0f0db4c643deac58 is now in staging. The new failure:

https://github.com/user-attachments/assets/6b253333-3b34-4a72-8312-ededfe0eb5ab

(As one of the maintainers of this package, I won't mind keeping `meta.broken` untouched if nobody actually needs this on darwin :shrug:)
