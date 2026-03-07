From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea-actions-runner: Add support for LoadCredential
Date: Sat, 07 Mar 2026 13:07:01 +0000
Message-ID: <483135.c4016462205@nixpkgs.nixlore.dev>
In-Reply-To: <483135@nixpkgs.nixlore.dev>
References: <483135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483135#issuecomment-4016462205
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Generally looks good, but this silently breaks for everyone who is currently using the `tokenFile` option. The safest way is probably to add a new option ontop while keeping the old behavior, but assert only one option is set at a time.

Sounds completely reasonable, so there would be an option to configure `tokenFile` and `tokenFile2` (I really hope you have a better name when `tokenFile2`) and a check that makes sure to throw an error explaining that one can not define both `tokenFile` and `tokenFile2`.
I have up for updating the merge request, if that is what you want/what it takes 😁
Should there be added a warning for people using `tokenFile` which explain that they should mode over to use `tokenFile2`?
