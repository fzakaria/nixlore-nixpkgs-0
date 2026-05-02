From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.django-mdeditor: drop
Date: Sat, 02 May 2026 07:23:55 +0000
Message-ID: <515503.c4363281892@nixpkgs.nixlore.dev>
In-Reply-To: <515503@nixpkgs.nixlore.dev>
References: <515503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515503#issuecomment-4363281892
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that this would be a breaking change and we're in feature freeze right now according to the [release schedule](https://github.com/NixOS/nixpkgs/issues/503391), so I'd suggest to mark the package as vulnerable now (both on unstable and on stable) and drop after the feature freeze is over.
