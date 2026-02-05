From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins.*: set pname
Date: Thu, 05 Feb 2026 21:11:29 +0000
Message-ID: <486594.c3856242502@nixpkgs.nixlore.dev>
In-Reply-To: <486594@nixpkgs.nixlore.dev>
References: <486594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486594#issuecomment-3856242502
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we keep it with the `pluginName` attribute or just get rid of it now and just use `pname`? Additionally this is a bit of a breaking if the name attributes are changed, so it might be good to mention it in the release-notes?
