From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fittrackee: 1.3.4 -> 1.3.5
Date: Sun, 13 Sep 2026 19:08:32 +0000
Message-ID: <561711.c5655439300@nixpkgs.nixlore.dev>
In-Reply-To: <561711@nixpkgs.nixlore.dev>
References: <561711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561711#issuecomment-5655439300
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should this be backported?

Thanks for checking! No, the version in 26.05 is so old that I would have to backport other python dependencies as well which then breaks other packages. We made the decision last security update to do this and also marked 26.05's version as insecure in https://github.com/NixOS/nixpkgs/pull/551140
