From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.{clion,datagrip,goland,jetbrains-{gateway,mps},rider,ruby-mine,rust-rover,webstorm}: -> latest
Date: Wed, 18 Nov 2026 05:24:01 +0000
Message-ID: <589747.c6969929891@nixpkgs.nixlore.dev>
In-Reply-To: <589747@nixpkgs.nixlore.dev>
References: <589747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589747#issuecomment-6969929891
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution. Please don't update multiple IDEs in one PR, unless there's a security update or you have confirmed yourself that all IDEs work properly. This also duplicates https://github.com/NixOS/nixpkgs/pull/585987 for ruby-mine and #585977 for webstorm. It's easier to keep track of the updates in separate PRs and make sure one IDE doesn't block all others, etc. The update bot will automatically open PRs for updates that build, people can then comment on these PRs to confirm the updates work properly.
