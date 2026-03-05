From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Thu, 05 Mar 2026 08:06:02 +0000
Message-ID: <483135.c4003127940@nixpkgs.nixlore.dev>
In-Reply-To: <483135@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135#issuecomment-4003127940
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally looks good, but this silently breaks for everyone who is currently using the `tokenFile` option. The safest way is probably to add a new option ontop while keeping the old behavior, but assert only one option is set at a time.
