From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Wed, 19 Nov 2025 23:47:38 +0000
Message-ID: <461605.c3555104012@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3555104012
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Nov 19 18:46:13 racecar open-webui[926388]: ModuleNotFoundError: No module named 'langchain.text_splitter'
Nov 19 18:46:13 racecar systemd[1]: open-webui.service: Main process exited, code=exited, status=1/FAILURE
```

Seems like `langchain.text_splitter` is still a missing dependency.
