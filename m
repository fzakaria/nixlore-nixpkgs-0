From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Tue, 03 Feb 2026 07:52:07 +0000
Message-ID: <485978.c3839669306@nixpkgs.nixlore.dev>
In-Reply-To: <485978@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#issuecomment-3839669306
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this pointer is also automatically created! I'm not sure there is much we can do about it as it seems to be the runtime behavior of llmster. We could try wrapping it in some ways but even if we get it to work somehow I assume it'll be fragile.
