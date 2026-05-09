From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] paperless-ngx-beta: init at 3.0.0-beta.rc1
Date: Sat, 09 May 2026 20:51:22 +0000
Message-ID: <517478.c4413644781@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478#issuecomment-4413644781
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair point

Though I do think there's value in:
a) having v3 early (there's a bunch of new features) and
b) having v2 and v3 in parallel for a while, because there are quite a few major breaking changes (dropping encryption, API v1, dropping some old DB migrations, etc)

Do you think it'd make sense to maybe have `paperless-ngx_3` in parallel to v2 for a while?
