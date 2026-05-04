From: "TerryGarcia" <TerryGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplex-chat-desktop: should require libnotify as a dependency for notifications
Date: Mon, 04 May 2026 00:36:05 +0000
Message-ID: <479493.c4367584349@nixpkgs.nixlore.dev>
In-Reply-To: <479493@nixpkgs.nixlore.dev>
References: <479493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479493#issuecomment-4367584349
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey everyone, sorry for the long delay on this one and thanks to @saltrocks for the original report and @Kladki for your contribution. I remembered about this issue today and decided to ask Claude what it thought I should do, and it convinced me to change my mind. I completely overlooked the fact that libnotify is a client library. So, I have created a pull request with changes that adds libnotify as a dependency. I see that the notifications do not show the proper app name, but it seems to me that is a bug that should be fixed upstream. Once again, sorry for not realizing this earlier. Thanks for your patience.
