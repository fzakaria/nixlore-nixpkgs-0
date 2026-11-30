From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Use master to speedup fetch
Date: Mon, 30 Nov 2026 12:07:45 +0000
Message-ID: <594018.c7277989143@nixpkgs.nixlore.dev>
In-Reply-To: <594018@nixpkgs.nixlore.dev>
References: <594018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594018#issuecomment-7277989143
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-and what do you think of `-v` instead of `--progress`? I wrote this PR a week after having this issue, and I used both, I just checked my history.
`-v` adds some info at the beginning:

```
POST git-upload-pack (297 bytes)
POST git-upload-pack (gzip 24505 to 12109 bytes)
```

I could also add `--no-tags` but I don't think we use tags much in this repo, right?

If `-v` has the green light, it would look like this:

```sh
git fetch origin master -v

# otherwise just
git fetch origin master
```
