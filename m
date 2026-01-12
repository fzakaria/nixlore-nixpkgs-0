From: "TerryGarcia" <TerryGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplex-chat-desktop: should require libnotify as a dependency for notifications
Date: Mon, 12 Jan 2026 22:51:31 +0000
Message-ID: <479493.c3740870777@nixpkgs.nixlore.dev>
In-Reply-To: <479493@nixpkgs.nixlore.dev>
References: <479493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479493#issuecomment-3740870777
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some thought, I see why you are asking to include the libnotify package as a dependency, but it doesn't seem right to me to add that package as a dependency because the user may not want to install that package, perhaps they like the default behavior or have some other alternative. So, I would say that this is not a bug and is probably better if the user manually specifies within their configuration that they want the libnotify package to be installed than I add it as a dependency to this package.
