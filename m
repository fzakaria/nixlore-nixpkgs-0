From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue template request: Module upgrade
Date: Sun, 02 Nov 2025 17:18:21 +0000
Message-ID: <457650.c3478121800@nixpkgs.nixlore.dev>
In-Reply-To: <457650@nixpkgs.nixlore.dev>
References: <457650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457650#issuecomment-3478121800
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary reason we removed package requests, is because it lead to checklist-contributions packaging up software that was not maintained. I don't think we have this problem for NixOS modules in general. Also the number of open module requests is much lower. I don't see an acute problem there, yet.

Personally, I don't see the value in opening such an issue, though. It's unlikely that somebody else will do the work for me. If I need something, I will need to step up and implement it.

In a perfect world (for me), we would:
- express all feature requests (new packages, package updates, new modules, new features to modules) as pull requests: You want something, you do the work.
- get rid of all build failure issues, because we have a better mechanism to tracking and notifying build failures (which we currently don't, so that's very hypothetical)
