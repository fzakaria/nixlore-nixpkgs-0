From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26, elixir_1_15, elixir_1_16: remove as EOL
Date: Tue, 07 Apr 2026 15:50:17 +0000
Message-ID: <505827.c4200352911@nixpkgs.nixlore.dev>
In-Reply-To: <505827@nixpkgs.nixlore.dev>
References: <505827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505827#issuecomment-4200352911
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pleroma build failure appears to be caused by `mochiweb`, which is pinned to version 2.18.0, released in 2018:

```
===> Compiling src/mochiweb_multipart.erl failed                                                                                                                             
mochiweb_multipart.erl:244:15: syntax error before: ','                                                                                                                      
mochiweb_multipart.erl:299:27: syntax error before: ','                                                                                                                      
                                                                                                                                                                             
mochiweb_multipart.erl:157:5: function feed_mp/2 undefined
```
