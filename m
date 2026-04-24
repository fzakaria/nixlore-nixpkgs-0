From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwx: 3.0.13 -> 4.0.0
Date: Fri, 24 Apr 2026 20:09:52 +0000
Message-ID: <511280.c4316001244@nixpkgs.nixlore.dev>
In-Reply-To: <511280@nixpkgs.nixlore.dev>
References: <511280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511280#issuecomment-4316001244
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build output contains an empty directory, and parts of the build seem to fail (though it doesn't stop to build there):

```
Running phase: unpackPhase
unpacking source archive /nix/store/2c7zy4gvq50qbk7jwcvd40q38sa4j7yz-source
source root is source/cmd/jwx
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
package github.com/lestrrat-go/jwx/v4/cmd/jwx
        imports github.com/lestrrat-go/jwx/v4/jwe
        imports github.com/lestrrat-go/jwx/v4/internal/json
        imports encoding/json/jsontext: build constraints exclude all Go files in /nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/encoding/json/jsontext
package github.com/lestrrat-go/jwx/v4/cmd/jwx
        imports github.com/lestrrat-go/jwx/v4/jwe
        imports github.com/lestrrat-go/jwx/v4/internal/json
        imports encoding/json/v2: build constraints exclude all Go files in /nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/encoding/json/v2
Running phase: checkPhase
# github.com/lestrrat-go/jwx/v4/cmd/jwx
package github.com/lestrrat-go/jwx/v4/cmd/jwx
        imports github.com/lestrrat-go/jwx/v4/jwe
        imports github.com/lestrrat-go/jwx/v4/internal/json
        imports encoding/json/jsontext: build constraints exclude all Go files in /nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/encoding/json/jsontext
# github.com/lestrrat-go/jwx/v4/cmd/jwx
package github.com/lestrrat-go/jwx/v4/cmd/jwx
        imports github.com/lestrrat-go/jwx/v4/jwe
        imports github.com/lestrrat-go/jwx/v4/internal/json
        imports encoding/json/v2: build constraints exclude all Go files in /nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/encoding/json/v2
FAIL    github.com/lestrrat-go/jwx/v4/cmd/jwx [setup failed]
FAIL
```
