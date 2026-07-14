From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 26.6.4 -> 26.7.0
Date: Tue, 14 Jul 2026 19:21:10 +0000
Message-ID: <540099.c4973069294@nixpkgs.nixlore.dev>
In-Reply-To: <540099@nixpkgs.nixlore.dev>
References: <540099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540099#issuecomment-4973069294
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Security fixes
> 
> * https://github.com/keycloak/keycloak/issues/49427 [https://github.com/advisories/GHSA-pq65-77rc-7r8c] Admin role rename TOCTOU bypasses checkAdminRoles — realm-wide escalation from manage-clients admin/rbac
> * https://github.com/keycloak/keycloak/issues/49430 [https://github.com/advisories/GHSA-wcvj-vpvw-9rr5] HTTP Parameter Pollution in OIDC redirect URI allows response parameter duplication oidc
> * https://github.com/keycloak/keycloak/issues/49432 [https://github.com/advisories/GHSA-q6h7-xxp7-7429] CIBA authentication flow bypasses brute-force account lockout oidc
> * https://github.com/keycloak/keycloak/issues/49766 [https://github.com/advisories/GHSA-6w3v-mcfh-m3q7] FGAP v1 allows unassigning any role admin/fine-grained-permissions

Please make a PR applying appropriate patches to 26.05.
