From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea: After=mysql.service but mysql isn't installed and used locally
Date: Fri, 26 Sep 2025 18:22:26 +0000
Message-ID: <446408.c3339938662@nixpkgs.nixlore.dev>
In-Reply-To: <446408@nixpkgs.nixlore.dev>
References: <446408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446408#issuecomment-3339938662
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it literally tells you that it's optional... set `services.gitea.database.type` to the DB type you're actually using.
