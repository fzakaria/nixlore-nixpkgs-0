From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netbox_4_5: init at 4.5.5
Date: Sun, 08 Feb 2026 08:24:31 +0000
Message-ID: <485109.c3866516518@nixpkgs.nixlore.dev>
In-Reply-To: <485109@nixpkgs.nixlore.dev>
References: <485109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485109#issuecomment-3866516518
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Netbox 4.2 and 4.3 have been removed. With the new Token format, the login tests in the CI no longer work as previously, and have been restructured.

The server-side pepper is mandatory as of 4.5, and a new option for it has been added.
