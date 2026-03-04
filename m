From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autopsy: fails to install on 25.11
Date: Wed, 04 Mar 2026 11:00:27 +0000
Message-ID: <492008.c3996791711@nixpkgs.nixlore.dev>
In-Reply-To: <492008@nixpkgs.nixlore.dev>
References: <492008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492008#issuecomment-3996791711
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the sleuthkit version on 25.11 is not compatible with the autopsy version. Once the backport PR is merged it should work on 25.11
