From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 24 Aug 2026 07:14:44 +0000
Message-ID: <487367.c5391910995@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5391910995
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My understanding is you would like to first provide all current available netbird packages and a basic module layer and then let the users add the "glue" code like reverse proxy routing, do I understand that correctly?

In principle, yes. I see a lot of PR's trying to do too much, and never landing. I would like to have well discussed interfaces designed for the different chunks (netbird-relay, netbird-proxy, fixes to the dashboard, etc), which are easier to review, and later have the third party things like IdP or reverse proxy, but once we have a solid foundation of the core netbird module.

IdP and reverse proxy also increase the complexity of the module, make it require more maintainability, and a lot of people already have them and can reuse, if not, it's documented. But still, it could be included, and the longer we post-pone, the higher the chances we can use something like RFC 189

> netbirds direction with the combined binary

do you have examples in the documentation? We should try to be aligned with the docs, so it feels familiar to the users.
