From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: 2.0.1.19 -> 2.1.1.4
Date: Fri, 15 May 2026 12:35:38 +0000
Message-ID: <516773.c4459798374@nixpkgs.nixlore.dev>
In-Reply-To: <516773@nixpkgs.nixlore.dev>
References: <516773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516773#issuecomment-4459798374
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood it's maybe enough if the error handling of that part checked for the existence of a `nuget.config` in another directory, or at least hinted it in the message. I mean it's fine having to do a "hack" like this one as long as one does not have to ask you to know what's happening :smile:.
