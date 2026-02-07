From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Sat, 07 Feb 2026 07:40:13 +0000
Message-ID: <486412.c3863880796@nixpkgs.nixlore.dev>
In-Reply-To: <486412@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#issuecomment-3863880796
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lgtm

Now the package does not build for me, it stops at resolving go dependencies. Shouldn't this be managed by buildGoModule?
```
Wails CLI v2.11.0


# Build Options

Platform(s)        | linux/amd64                                                 
Compiler           | /nix/store/zzvsjgylnphvhms3lgr2qlwdxmc68z66-go-1.25.5/bin/go
Skip Bindings      | false                                                       
Build Mode         | production                                                  
Devtools           | false                                                       
Frontend Directory | /build/source/frontend                                      
Obfuscated         | false                                                       
Skip Frontend      | false                                                       
Compress           | false                                                       
Package            | true                                                        
Clean Bin Dir      | false                                                       
LDFlags            |                                                             
Tags               | [webkit2_41]                                                
Race Detector      | false                                                       
Output File        | spotiflac                                                   


# Building target: linux/amd64

  • Generating bindings:   ERROR   
          go: downloading github.com/stretchr/testify v1.10.0
          go: downloading golang.org/x/sync v0.18.0
          go: downloading github.com/icza/mighty v0.0.0-20180919140131-cfd07d671de6
          go: downloading github.com/matryer/is v1.4.1
          go: downloading github.com/samber/lo v1.52.0
          go: downloading github.com/leaanthony/gosod v1.0.4
          go: downloading github.com/gorilla/websocket v1.5.3
          go: downloading github.com/labstack/echo/v4 v4.13.4
          go: downloading github.com/wailsapp/go-webview2 v1.0.23
          go: downloading github.com/wailsapp/mimetype v1.4.1
          go: downloading golang.org/x/net v0.47.0
          go: downloading github.com/leaanthony/debme v1.2.1
          go: downloading github.com/tkrajina/go-reflector v0.5.8
          go: downloading github.com/pkg/browser v0.0.0-20240102092130-5ac0b6a4141c
          go: downloading github.com/bep/debounce v1.2.1
          go: downloading github.com/godbus/dbus/v5 v5.2.0
          go: downloading github.com/go-ole/go-ole v1.3.0
          go: downloading github.com/google/uuid v1.6.0
          go: downloading github.com/labstack/gommon v0.4.2
          go: downloading golang.org/x/crypto v0.45.0
          go: downloading github.com/mattn/go-isatty v0.0.20
          go: downloading github.com/mattn/go-colorable v0.1.14
          go: downloading github.com/valyala/fasttemplate v1.2.2
          go: downloading github.com/valyala/bytebufferpool v1.0.0
          go: downloading github.com/jchv/go-winloader v0.0.0-20250406163304-c1995be93bd1
          go: spotiflac/backend imports
          	github.com/pquerna/otp tested by
          	github.com/pquerna/otp.test imports
          	github.com/stretchr/testify/require: github.com/stretchr/testify@v1.10.0: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/stretchr/testify/@v/v1.10.0.zip: no such file or directory
          go: spotiflac/backend imports
          	github.com/pquerna/otp/totp tested by
          	github.com/pquerna/otp/totp.test imports
          	github.com/stretchr/testify/assert: github.com/stretchr/testify@v1.10.0: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/stretchr/testify/@v/v1.10.0.zip: no such file or directory
          go: spotiflac/backend imports
          	go.etcd.io/bbolt tested by
          	go.etcd.io/bbolt.test imports
          	golang.org/x/sync/errgroup: golang.org/x/sync@v0.18.0: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/golang.org/x/sync/@v/v0.18.0.zip: no such file or directory
          go: spotiflac imports
          	github.com/wailsapp/wails/v2/pkg/options imports
          	github.com/wailsapp/wails/v2/pkg/menu tested by
          	github.com/wailsapp/wails/v2/pkg/menu.test imports
          	github.com/matryer/is: github.com/matryer/is@v1.4.1: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/matryer/is/@v/v1.4.1.zip: no such file or directory
          go: spotiflac/backend imports
          	github.com/mewkiz/flac imports
          	github.com/icza/bitio tested by
          	github.com/icza/bitio.test imports
          	github.com/icza/mighty: github.com/icza/mighty@v0.0.0-20180919140131-cfd07d671de6: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/icza/mighty/@v/v0.0.0-20180919140131-cfd07d671de6.zip: no such file or directory
          go: spotiflac imports
          	github.com/wailsapp/wails/v2 imports
          	github.com/wailsapp/wails/v2/pkg/application imports
          	github.com/wailsapp/wails/v2/internal/app imports
          	github.com/leaanthony/gosod tested by
          	github.com/leaanthony/gosod.test imports
          	github.com/leaanthony/debme: github.com/leaanthony/debme@v1.2.1: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/leaanthony/debme/@v/v1.2.1.zip: no such file or directory
          
          exit status 1

  ERROR   
          go: downloading github.com/stretchr/testify v1.10.0
          go: downloading golang.org/x/sync v0.18.0
          go: downloading github.com/icza/mighty v0.0.0-20180919140131-cfd07d671de6
          go: downloading github.com/matryer/is v1.4.1
          go: downloading github.com/samber/lo v1.52.0
          go: downloading github.com/leaanthony/gosod v1.0.4
          go: downloading github.com/gorilla/websocket v1.5.3
          go: downloading github.com/labstack/echo/v4 v4.13.4
          go: downloading github.com/wailsapp/go-webview2 v1.0.23
          go: downloading github.com/wailsapp/mimetype v1.4.1
          go: downloading golang.org/x/net v0.47.0
          go: downloading github.com/leaanthony/debme v1.2.1
          go: downloading github.com/tkrajina/go-reflector v0.5.8
          go: downloading github.com/pkg/browser v0.0.0-20240102092130-5ac0b6a4141c
          go: downloading github.com/bep/debounce v1.2.1
          go: downloading github.com/godbus/dbus/v5 v5.2.0
          go: downloading github.com/go-ole/go-ole v1.3.0
          go: downloading github.com/google/uuid v1.6.0
          go: downloading github.com/labstack/gommon v0.4.2
          go: downloading golang.org/x/crypto v0.45.0
          go: downloading github.com/mattn/go-isatty v0.0.20
          go: downloading github.com/mattn/go-colorable v0.1.14
          go: downloading github.com/valyala/fasttemplate v1.2.2
          go: downloading github.com/valyala/bytebufferpool v1.0.0
          go: downloading github.com/jchv/go-winloader v0.0.0-20250406163304-c1995be93bd1
          go: spotiflac/backend imports
          	github.com/pquerna/otp tested by
          	github.com/pquerna/otp.test imports
          	github.com/stretchr/testify/require: github.com/stretchr/testify@v1.10.0: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/stretchr/testify/@v/v1.10.0.zip: no such file or directory
          go: spotiflac/backend imports
          	github.com/pquerna/otp/totp tested by
          	github.com/pquerna/otp/totp.test imports
          	github.com/stretchr/testify/assert: github.com/stretchr/testify@v1.10.0: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/stretchr/testify/@v/v1.10.0.zip: no such file or directory
          go: spotiflac/backend imports
          	go.etcd.io/bbolt tested by
          	go.etcd.io/bbolt.test imports
          	golang.org/x/sync/errgroup: golang.org/x/sync@v0.18.0: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/golang.org/x/sync/@v/v0.18.0.zip: no such file or directory
          go: spotiflac imports
          	github.com/wailsapp/wails/v2/pkg/options imports
          	github.com/wailsapp/wails/v2/pkg/menu tested by
          	github.com/wailsapp/wails/v2/pkg/menu.test imports
          	github.com/matryer/is: github.com/matryer/is@v1.4.1: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/matryer/is/@v/v1.4.1.zip: no such file or directory
          go: spotiflac/backend imports
          	github.com/mewkiz/flac imports
          	github.com/icza/bitio tested by
          	github.com/icza/bitio.test imports
          	github.com/icza/mighty: github.com/icza/mighty@v0.0.0-20180919140131-cfd07d671de6: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/icza/mighty/@v/v0.0.0-20180919140131-cfd07d671de6.zip: no such file or directory
          go: spotiflac imports
          	github.com/wailsapp/wails/v2 imports
          	github.com/wailsapp/wails/v2/pkg/application imports
          	github.com/wailsapp/wails/v2/internal/app imports
          	github.com/leaanthony/gosod tested by
          	github.com/leaanthony/gosod.test imports
          	github.com/leaanthony/debme: github.com/leaanthony/debme@v1.2.1: reading file:///nix/store/pss638zdswca04arqfj18s6x157q8wx8-spotiflac-7.0.7-go-modules/github.com/leaanthony/debme/@v/v1.2.1.zip: no such file or directory
          
          exit status 1
 ♥   If Wails is useful to you or your company, please consider sponsoring the project:
https://github.com/sponsors/leaanthony

```
