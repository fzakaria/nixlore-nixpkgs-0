From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netbox 4.5.7: broken with django-tables2 3.0.0 (TemplateSyntaxError: querystring tag renamed)
Date: Tue, 28 Apr 2026 20:19:27 +0000
Message-ID: <512843.c4338760472@nixpkgs.nixlore.dev>
In-Reply-To: <512843@nixpkgs.nixlore.dev>
References: <512843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512843#issuecomment-4338760472
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the detailed issue!

Turns out upgrading to 4.5.8 or 4.5.9 isn't enough, upstream decided to postpone the django-tables2 upgrade for the next major release. I've proposed PR #514527 which has the upgrade patch, but didn't have time to check if the plugins have a similar issue.
