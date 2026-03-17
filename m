From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: default to `emptyValue`
Date: Tue, 17 Mar 2026 16:26:18 +0000
Message-ID: <500104.c4076283497@nixpkgs.nixlore.dev>
In-Reply-To: <500104@nixpkgs.nixlore.dev>
References: <500104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500104#issuecomment-4076283497
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I can think of is modules that rely on the unset error to get the user to read the docs for it before setting a value. I think we should really have a way to customize the error thrown by options if unset though, which would override emptyValue, but that wouldn't conflict with this work, so this seems fine.
