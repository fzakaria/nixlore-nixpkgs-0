From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davis: fails to launch on x86_64-linux
Date: Fri, 09 Jan 2026 07:38:07 +0000
Message-ID: <478020.c3727564329@nixpkgs.nixlore.dev>
In-Reply-To: <478020@nixpkgs.nixlore.dev>
References: <478020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478020#issuecomment-3727564329
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same behaviour with kimai.

It seems `php.buildComposerProject2` is no longer creating the file `vendor/autoload_runtime.php` which these webapps expect to exist (correctly, afaict from documentation).
