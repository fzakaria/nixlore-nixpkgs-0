From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: the app is not starting
Date: Fri, 14 Nov 2025 11:15:53 +0000
Message-ID: <461072.c3532254438@nixpkgs.nixlore.dev>
In-Reply-To: <461072@nixpkgs.nixlore.dev>
References: <461072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461072#issuecomment-3532254438
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a problem with your Qt theme. Could you run the launcher with the following command?
```
env QT_QPA_PLATFORMTHEME=a-platform-theme-that-doesnt-exist prismlauncher
```
