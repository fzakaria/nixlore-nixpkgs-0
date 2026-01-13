From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplex-chat-desktop: should require libnotify as a dependency for notifications
Date: Tue, 13 Jan 2026 00:25:17 +0000
Message-ID: <479493.c3741181997@nixpkgs.nixlore.dev>
In-Reply-To: <479493@nixpkgs.nixlore.dev>
References: <479493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479493#issuecomment-3741181997
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I interpret the default notification behavior without libnotify as a fallback. I genuinely do not see the possibility of someone preferring the default behavior. Even someone with a very minimal desktop will have a notification daemon like dunst. You could add the option of installing it without the dependency, but I think it's a feature most users will want.
