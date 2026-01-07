From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpqxx: enable tests, enable structuredAttrs
Date: Wed, 07 Jan 2026 17:12:57 +0000
Message-ID: <476936.c3719883630@nixpkgs.nixlore.dev>
In-Reply-To: <476936@nixpkgs.nixlore.dev>
References: <476936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476936#issuecomment-3719883630
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll take a look if we can default our postgresql test hook to either accept arguments for initdb or change the default to UTF8. Main reason I didn't change it yet is because it will rebuild everything depending on that hook, so it'll likely be quite an impactful change. And there may be fallout too (though I wouldn't expect much).
