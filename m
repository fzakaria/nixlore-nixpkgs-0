From: "sinrohit-desco" <sinrohit-desco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: enable http plugin and expose headers for SSL detection
Date: Wed, 11 Feb 2026 19:08:19 +0000
Message-ID: <489504.c3886381457@nixpkgs.nixlore.dev>
In-Reply-To: <489504@nixpkgs.nixlore.dev>
References: <489504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489504#issuecomment-3886381457
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building it by overriding `plugins = [ "http" ]` 

```console
λ /nix/store/w1r9n3gx1bkfzmnm4dxaq1b3dnnsq007-uwsgi-2.0.31/bin/uwsgi --help | grep https
    --https-socket                          bind to the specified UNIX/TCP socket using HTTPS protocol
    --https-socket-modifier1                force the specified modifier1 when using HTTPS protocol
    --https-socket-modifier2                force the specified modifier2 when using HTTPS protocol
    --https                                 add an https router/server on the specified address with specified certificate and key
    --https2                                add an https/spdy router/server using keyval options
    --https-export-cert                     export uwsgi variable HTTPS_CC containing the raw client certificate
    --https-session-context                 set the session id context to the specified value
    --http-to-https                         add an http router/server on the specified address and redirect all of the requests to https
```
