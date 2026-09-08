From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcpc: 0.52.1 -> 0.53.0
Date: Tue, 08 Sep 2026 18:52:35 +0000
Message-ID: <552674.c5590210638@nixpkgs.nixlore.dev>
In-Reply-To: <552674@nixpkgs.nixlore.dev>
References: <552674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552674#issuecomment-5590210638
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Startup fails with:

```
terminate called after throwing an instance of 'std::runtime_error'
  what():  gdk_pixbuf_new_from_file() has failed
```

That being said, it's needed for building with glibc >2.42 (#557451)
