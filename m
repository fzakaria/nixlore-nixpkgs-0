From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types: add types.option
Date: Fri, 03 Apr 2026 13:55:41 +0000
Message-ID: <499945.c4183580506@nixpkgs.nixlore.dev>
In-Reply-To: <499945@nixpkgs.nixlore.dev>
References: <499945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499945#issuecomment-4183580506
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why a `deferredModule` is not sufficient? Encapsulating one or more options into a deferredModule, importing it along, where you need it?
