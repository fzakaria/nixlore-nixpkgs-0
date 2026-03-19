From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 19 Mar 2026 19:04:10 +0000
Message-ID: <500271.c4092616592@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4092616592
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good middle ground for small deployments is a dedicated passwd-file. I don't think anybody should be going with LDAP unless they already run OpenLDAP or, more common these days, an IDM (Authentik, Keycloak, Kanidm, ...) which can speak LDAP to legacy applications.
