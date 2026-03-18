From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak: kc.sh export fails with a stacktrace
Date: Wed, 18 Mar 2026 12:52:21 +0000
Message-ID: <500927.c4082287046@nixpkgs.nixlore.dev>
In-Reply-To: <500927@nixpkgs.nixlore.dev>
References: <500927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500927#issuecomment-4082287046
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azban Hi there, I just double checked and yes, Keycloak is up.

When I first run the command, I see the following text:

```
Changest detected in configuration. Updating the server image.
WARNING: Usage of the default value for the db option in the production profile is deprecated. Please explicitly set the db instead.
Updating the configuration and installing your custom providers, if any. Please wait.
```

Does that perhaps insinuate that kc.sh is using a default configuration instead of the one used by the systemd unit?
