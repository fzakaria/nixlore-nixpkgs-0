From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peering-manager: 1.9.7 -> 1.10.1, use django 5.2
Date: Wed, 03 Dec 2025 10:20:24 +0000
Message-ID: <467416.c3606106916@nixpkgs.nixlore.dev>
In-Reply-To: <467416@nixpkgs.nixlore.dev>
References: <467416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467416#issuecomment-3606106916
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason for backport: peering-manager is transitively broken (‘python3.13-social-auth-app-django-5.5.1’ is marked as broken with django <5.1)
