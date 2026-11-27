From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.24.3036 -> 0.25.39
Date: Fri, 27 Nov 2026 21:34:51 +0000
Message-ID: <594345.patch.d83b70ba8da1@nixpkgs.nixlore.dev>
In-Reply-To: <594345@nixpkgs.nixlore.dev>
References: <594345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594345/commits/d83b70ba8da1c5453dcb1c1f7d54213946062f76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b15f4a7ec88c4109ea2bdca375cbb9c826f7434c)
---
 pkgs/by-name/ja/jackett/deps.json   | 220 +++++++++++++---------------
 pkgs/by-name/ja/jackett/package.nix |  12 +-
 2 files changed, 111 insertions(+), 121 deletions(-)

diff --git a/pkgs/by-name/ja/jackett/deps.json b/pkgs/by-name/ja/jackett/deps.json
index c48ae695a649..8af41005ad63 100644
--- a/pkgs/by-name/ja/jackett/deps.json
+++ b/pkgs/by-name/ja/jackett/deps.json
@@ -1,8 +1,8 @@
 [
   {
     "pname": "AngleSharp",
-    "version": "1.5.0",
-    "hash": "sha256-290+oGXJRDf3q06rRrcQmg3XbKYhgIa6xjn5vUJWRJ4="
+    "version": "1.10.2",
+    "hash": "sha256-WuSAM2pNSxP8uPrQUnsL8dZtGm0qtkTQageI+X9+9ds="
   },
   {
     "pname": "AngleSharp",
@@ -11,8 +11,8 @@
   },
   {
     "pname": "AngleSharp.Xml",
-    "version": "1.2.0",
-    "hash": "sha256-o03pwOwChufKpUzy4vneETKc1UC/oBvW2FOeTxeH4e4="
+    "version": "1.3.0",
+    "hash": "sha256-qZhU89DwZNloU354IFQXWm6OWSbm+GdIwZMMy5HQ4Ck="
   },
   {
     "pname": "Autofac",
@@ -61,53 +61,58 @@
   },
   {
     "pname": "Microsoft.AspNetCore.Cryptography.Internal",
-    "version": "9.0.22",
-    "hash": "sha256-3E0qfLwMqHu+Nu99CabROgMGoZbZ/NRh3gDCPHbAEPQ="
+    "version": "10.0.15",
+    "hash": "sha256-ov2FsLKlvT5hmAxduWU1fkFla38NF7xIAczeYet5XnU="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection",
-    "version": "9.0.22",
-    "hash": "sha256-EpXryy5Z8S9DZiPF7RY9n9Hd0CeXOGpMI36PIb7n49U="
+    "version": "10.0.15",
+    "hash": "sha256-3nWQGNcejFnmR23YiwVU1XcjOfpI70EDGAkaWyZB2YA="
   },
   {
     "pname": "Microsoft.AspNetCore.DataProtection.Abstractions",
-    "version": "9.0.22",
-    "hash": "sha256-eYuVULifBsdd5t9SEFnQ/KbGRgvIPC7HQwqyO0dtK5g="
+    "version": "10.0.15",
+    "hash": "sha256-cwmpwb1+PgJQOthe8l7Shd14j0MFvUo7QdwVUkuIZIc="
   },
   {
     "pname": "Microsoft.AspNetCore.Http",
-    "version": "2.3.13",
-    "hash": "sha256-jsx9DjIhnAi3Vjj5X6fLk2/RSx0CHb2Vo1o1ySiKxQw="
+    "version": "2.3.14",
+    "hash": "sha256-7q5tJrQAAFOayaWLvLeTVyzskwBAg0wy9BBBxJpOmv4="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Abstractions",
-    "version": "2.3.12",
-    "hash": "sha256-sUVALuHYiUaafAar4rTpzoy8qupNEHUOb2yMyWQQbfM="
+    "version": "2.3.13",
+    "hash": "sha256-pB5cs0GZoU8rxOFdSKYcrlwWaWmCVI8Ej3tpBs6PQvM="
   },
   {
     "pname": "Microsoft.AspNetCore.Http.Features",
-    "version": "2.3.11",
-    "hash": "sha256-cBy44q+ZSkY4DHpPamOAyVmPPiK+s2K8oOShk53VEMs="
+    "version": "2.3.12",
+    "hash": "sha256-N5ccY0FCdFnbtwfuj+rFt/LUS+1D/uZ8edUvEvrXwpI="
   },
   {
     "pname": "Microsoft.AspNetCore.JsonPatch",
-    "version": "9.0.22",
-    "hash": "sha256-7Lrvabr7SO5rEzxBxD7NO1ei2R9icJrzjisE+NeR04k="
+    "version": "10.0.15",
+    "hash": "sha256-gvhMmUQrOfxYH5mvHkd+hRX/rl2XazOt3Q4c1B5wvPA="
   },
   {
     "pname": "Microsoft.AspNetCore.Mvc.NewtonsoftJson",
-    "version": "9.0.22",
-    "hash": "sha256-DYgMKDVK/8hODXaEMYiUlmRUHJnrmYi0PyoOKCidmyA="
+    "version": "10.0.15",
+    "hash": "sha256-D8EjcmKLLfq+3R2m4bMeXuENr3WZbJQOlnYot5Q4b1c="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "2.3.12",
-    "hash": "sha256-js0KyvQlV2ZeQxuLHU8dNj6N1szO3xP3RPo0tpGjPFo="
+    "version": "2.3.13",
+    "hash": "sha256-pATeIF5YFKEJt8VFQ42U2NHPnFi8MVpQoAxGqfnvHtk="
   },
   {
     "pname": "Microsoft.AspNetCore.WebUtilities",
-    "version": "2.3.13",
-    "hash": "sha256-pATeIF5YFKEJt8VFQ42U2NHPnFi8MVpQoAxGqfnvHtk="
+    "version": "2.3.14",
+    "hash": "sha256-r2N0jQeSaLH5cBHx1lp+a5wH3lZuSQTBtgS7Q4xQzVk="
+  },
+  {
+    "pname": "Microsoft.Bcl.AsyncInterfaces",
+    "version": "10.0.15",
+    "hash": "sha256-kUUVWr150TjF2oQw+QLHkXP5qJahVKOF+YYLhldO0Rk="
   },
   {
     "pname": "Microsoft.Bcl.AsyncInterfaces",
@@ -124,11 +129,6 @@
     "version": "8.0.0",
     "hash": "sha256-9aWmiwMJKrKr9ohD1KSuol37y+jdDxPGJct3m2/Bknw="
   },
-  {
-    "pname": "Microsoft.Bcl.AsyncInterfaces",
-    "version": "9.0.22",
-    "hash": "sha256-Y+jfU82hQrWMnF5zwkVPNSj4kP7JN3ZYNWWa/kPqpew="
-  },
   {
     "pname": "Microsoft.Bcl.TimeProvider",
     "version": "8.0.0",
@@ -145,20 +145,15 @@
     "hash": "sha256-Enknv2RsFF68lEPdrf5M+BpV1kHoLTVRApKUwuk/pj0="
   },
   {
-    "pname": "Microsoft.Extensions.Configuration",
-    "version": "9.0.22",
-    "hash": "sha256-wh/0o14UEXwT+NKkDSOwtOxh8JG00gjvZYktgGLLDug="
+    "pname": "Microsoft.Extensions.Configuration.Abstractions",
+    "version": "10.0.15",
+    "hash": "sha256-641Ah2yscfzSE+Um6rGbxPKuRq5rdVI7N3bns4c6Rq4="
   },
   {
     "pname": "Microsoft.Extensions.Configuration.Abstractions",
     "version": "8.0.0",
     "hash": "sha256-4eBpDkf7MJozTZnOwQvwcfgRKQGcNXe0K/kF+h5Rl8o="
   },
-  {
-    "pname": "Microsoft.Extensions.Configuration.Abstractions",
-    "version": "9.0.22",
-    "hash": "sha256-GsscDdKSFry6No4yCPTMYcNpE/HjyFIPQ/xXSamyTyw="
-  },
   {
     "pname": "Microsoft.Extensions.DependencyInjection",
     "version": "8.0.0",
@@ -166,28 +161,28 @@
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
+    "version": "10.0.15",
+    "hash": "sha256-AZITXEyM9A9ih8ZOSC4NDA5e4ok64WJOefkcA057BuI="
   },
   {
     "pname": "Microsoft.Extensions.DependencyInjection.Abstractions",
-    "version": "9.0.22",
-    "hash": "sha256-tlXh8BIq8BmtNgk1a2q1JHkkMbI4nuhtN/+zoR0+AZg="
+    "version": "8.0.0",
+    "hash": "sha256-75KzEGWjbRELczJpCiJub+ltNUMMbz5A/1KQU+5dgP8="
   },
   {
     "pname": "Microsoft.Extensions.Diagnostics.Abstractions",
-    "version": "9.0.22",
-    "hash": "sha256-3mKYNSMWtw6Ar0zIIw2OdFqn053wl6nFAnIaz2k94NM="
+    "version": "10.0.15",
+    "hash": "sha256-vzVIGRfekcbSGX1+m+SlMb7QjjvcWiwYA9EDD5tetg4="
   },
   {
     "pname": "Microsoft.Extensions.FileProviders.Abstractions",
-    "version": "9.0.22",
-    "hash": "sha256-xXDd8Nw5mDDPJUW+1/detDC4jkSSWpI9lIJTWuQslF0="
+    "version": "10.0.15",
+    "hash": "sha256-Vpe5Zqt2d1/+ipiIXxs43rTUYBpn3kItN4hatEG5jBo="
   },
   {
     "pname": "Microsoft.Extensions.Hosting.Abstractions",
-    "version": "9.0.22",
-    "hash": "sha256-+enIYTkqvJfogPyF2gSeEhACqvG9taTbN5xHh/qvAV0="
+    "version": "10.0.15",
+    "hash": "sha256-VNV2rFFa3ia0hm9tNf6P6RZ2X+L2/W5gfLJHuGW1Zbw="
   },
   {
     "pname": "Microsoft.Extensions.Logging",
@@ -196,19 +191,24 @@
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "8.0.0",
-    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
+    "version": "10.0.15",
+    "hash": "sha256-5PiX8pTq8xgnb25dFvvVufxUZdmwiAB0Fr7vlAYvCYs="
   },
   {
     "pname": "Microsoft.Extensions.Logging.Abstractions",
-    "version": "9.0.22",
-    "hash": "sha256-HJCPg6nvnAHo1Ta4KEjrbLD9Cr21U9q1RuNCaONFkjo="
+    "version": "8.0.0",
+    "hash": "sha256-Jmddjeg8U5S+iBTwRlVAVLeIHxc4yrrNgqVMOB7EjM4="
   },
   {
     "pname": "Microsoft.Extensions.ObjectPool",
     "version": "8.0.11",
     "hash": "sha256-xutYzUA86hOg0NfLcs/NPylKvNcNohucY1LpSEkkaps="
   },
+  {
+    "pname": "Microsoft.Extensions.Options",
+    "version": "10.0.15",
+    "hash": "sha256-8Jh+A5CVAEALbpFtrv7Fse/pNKJuxr9fBgqRjVa0+mM="
+  },
   {
     "pname": "Microsoft.Extensions.Options",
     "version": "8.0.0",
@@ -220,24 +220,19 @@
     "hash": "sha256-AjcldddddtN/9aH9pg7ClEZycWtFHLi9IPe1GGhNQys="
   },
   {
-    "pname": "Microsoft.Extensions.Options",
-    "version": "9.0.22",
-    "hash": "sha256-dqig809KFfuU56c2AuVHq3U/X+3XBBXAeFe8lVsMO7M="
+    "pname": "Microsoft.Extensions.Primitives",
+    "version": "10.0.15",
+    "hash": "sha256-W+EzkWgBumLOA93pNnt6iOC+v5n4RLWY/SK09vNg9sU="
   },
   {
     "pname": "Microsoft.Extensions.Primitives",
     "version": "8.0.0",
     "hash": "sha256-FU8qj3DR8bDdc1c+WeGZx/PCZeqqndweZM9epcpXjSo="
   },
-  {
-    "pname": "Microsoft.Extensions.Primitives",
-    "version": "9.0.22",
-    "hash": "sha256-CSbolVyM+K+Y24XkBzlSS/MiF+jm7Pyp0yT1kutDU0E="
-  },
   {
     "pname": "Microsoft.Net.Http.Headers",
-    "version": "2.3.12",
-    "hash": "sha256-oXMVH/BY9JjpZ7Rr5wPc1911mJI3vqxe+W9ZYnuyffE="
+    "version": "2.3.13",
+    "hash": "sha256-0mq/K+DvkYZUrtDzgZ/vCyCXWkjFu+SxjPUk9aVAGAw="
   },
   {
     "pname": "Microsoft.NET.Test.Sdk",
@@ -249,11 +244,6 @@
     "version": "1.1.0",
     "hash": "sha256-FeM40ktcObQJk4nMYShB61H/E8B7tIKfl9ObJ0IOcCM="
   },
-  {
-    "pname": "Microsoft.NETCore.Platforms",
-    "version": "5.0.0",
-    "hash": "sha256-LIcg1StDcQLPOABp4JRXIs837d7z0ia6+++3SF3jl1c="
-  },
   {
     "pname": "Microsoft.Testing.Extensions.Telemetry",
     "version": "1.8.4",
@@ -401,13 +391,13 @@
   },
   {
     "pname": "Polly",
-    "version": "8.9.0",
-    "hash": "sha256-NRcG/Wt9N9utwENjkIsKDuY0z+kQM0nn1s+ZELDzwVM="
+    "version": "8.9.1",
+    "hash": "sha256-2UWNK8OSZGc5l4BoXQVi+hS4Slkbs6GUngFReUSj8l8="
   },
   {
     "pname": "Polly.Core",
-    "version": "8.9.0",
-    "hash": "sha256-58jnPAOAYzTyv0MRNtUcAbz+oBUyNzA52uhdhCOgSOU="
+    "version": "8.9.1",
+    "hash": "sha256-tEgYGL/UEgsMV/0zUVnCblalMygVRdFX9cldMcboLy8="
   },
   {
     "pname": "SharpZipLib",
@@ -430,9 +420,9 @@
     "hash": "sha256-c2QlgFB16IlfBms5YLsTCFQ/QeKoS6ph1a9mdRkq/Jc="
   },
   {
-    "pname": "System.Collections.Immutable",
-    "version": "8.0.0",
-    "hash": "sha256-F7OVjKNwpqbUh8lTidbqJWYi476nsq9n+6k0+QVRo3w="
+    "pname": "System.Buffers",
+    "version": "4.6.1",
+    "hash": "sha256-sARR6R0Bb77Aka0eNh86cBXh2R1AR/fkinRFWypnPXk="
   },
   {
     "pname": "System.ComponentModel.Annotations",
@@ -449,11 +439,6 @@
     "version": "6.0.0",
     "hash": "sha256-fPV668Cfi+8pNWrvGAarF4fewdPVEDwlJWvJk0y+Cms="
   },
-  {
-    "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "5.0.0",
-    "hash": "sha256-6mW3N6FvcdNH/pB58pl+pFSCGWgyaP4hfVtC/SMWDV4="
-  },
   {
     "pname": "System.Diagnostics.DiagnosticSource",
     "version": "7.0.2",
@@ -461,8 +446,8 @@
   },
   {
     "pname": "System.Diagnostics.EventLog",
-    "version": "9.0.22",
-    "hash": "sha256-96VJNovTmgAcOiSM2Afw4fInXfIdBxObjq8USdw9NJU="
+    "version": "10.0.15",
+    "hash": "sha256-hmUKTk6TacUjylZw/va6drSn8lzJr+gpH85Q5KIqBlE="
   },
   {
     "pname": "System.Drawing.Common",
@@ -476,18 +461,13 @@
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "4.6.0",
-    "hash": "sha256-cCtFmQlk0TFBWbZLVh/c258lyF3X4mPWkyb625d8PmU="
+    "version": "10.0.15",
+    "hash": "sha256-VwGKGiZ7yJCR35v1DmNMEk+PQbIXqiOv5nYX1RL/GDY="
   },
   {
     "pname": "System.IO.Pipelines",
-    "version": "5.0.1",
-    "hash": "sha256-2zT5uBiyYm+jLIoJppIKJttTtpcMNKxd7Li0QEVjbv8="
-  },
-  {
-    "pname": "System.IO.Pipelines",
-    "version": "9.0.22",
-    "hash": "sha256-NTJNmTDF8bagYvtyI9FiJNZEsHb+rRmQeMC80Iz5bmc="
+    "version": "4.6.0",
+    "hash": "sha256-cCtFmQlk0TFBWbZLVh/c258lyF3X4mPWkyb625d8PmU="
   },
   {
     "pname": "System.Memory",
@@ -504,15 +484,20 @@
     "version": "4.5.5",
     "hash": "sha256-EPQ9o1Kin7KzGI5O3U3PUQAZTItSbk9h/i4rViN3WiI="
   },
+  {
+    "pname": "System.Memory",
+    "version": "4.6.3",
+    "hash": "sha256-JgeK63WMmumF6L+FH5cwJgYdpqXrSDcgTQwtIgTHKVU="
+  },
   {
     "pname": "System.Numerics.Vectors",
     "version": "4.4.0",
     "hash": "sha256-auXQK2flL/JpnB/rEcAcUm4vYMCYMEMiWOCAlIaqu2U="
   },
   {
-    "pname": "System.Reflection.Metadata",
-    "version": "8.0.0",
-    "hash": "sha256-dQGC30JauIDWNWXMrSNOJncVa1umR1sijazYwUDdSIE="
+    "pname": "System.Numerics.Vectors",
+    "version": "4.6.1",
+    "hash": "sha256-K8UAqG3LAvIDLW2Hf54tbp5KeQgOVyObQZhnnUAx8sc="
   },
   {
     "pname": "System.Runtime.CompilerServices.Unsafe",
@@ -530,34 +515,34 @@
     "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
   },
   {
-    "pname": "System.Security.AccessControl",
-    "version": "5.0.0",
-    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
+    "pname": "System.Runtime.CompilerServices.Unsafe",
+    "version": "6.1.2",
+    "hash": "sha256-X2p/U680Zfkr622oc+vg5JYgbDEzE7mLre5DVaayWTc="
   },
   {
     "pname": "System.Security.AccessControl",
-    "version": "6.0.0",
-    "hash": "sha256-qOyWEBbNr3EjyS+etFG8/zMbuPjA+O+di717JP9Cxyg="
+    "version": "5.0.0",
+    "hash": "sha256-ueSG+Yn82evxyGBnE49N4D+ngODDXgornlBtQ3Omw54="
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "9.0.22",
-    "hash": "sha256-AR4Lr+i6HPdF/RXGfHXIDF2e9lRXbN6nW1LjcTQKj0Y="
+    "version": "10.0.15",
+    "hash": "sha256-ctNJYS2jnSHuLuRd+89Fx9gJCMz6vVtk2lumHHG0amA="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "6.0.0",
-    "hash": "sha256-Wi9I9NbZlpQDXgS7Kl06RIFxY/9674S7hKiYw5EabRY="
+    "version": "10.0.15",
+    "hash": "sha256-Kh309OpAo7K6pV0RCJIxU2Bdi4ZSg11UhVr5GT3FvXQ="
   },
   {
     "pname": "System.Security.Cryptography.ProtectedData",
-    "version": "9.0.22",
-    "hash": "sha256-kSU6HBh1aVqyxtfkdVJrB39hPdADmT+Dq5RpPYZjOhU="
+    "version": "6.0.0",
+    "hash": "sha256-Wi9I9NbZlpQDXgS7Kl06RIFxY/9674S7hKiYw5EabRY="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "9.0.22",
-    "hash": "sha256-xik1og1Z+wpYsX/Pn4vy58HDCWy9NwT/+i9UTFz/LfQ="
+    "version": "10.0.15",
+    "hash": "sha256-/YLg7i3lO4poP0WDjUtlQ4Ghg8FhDmCHu/JLz6XW7H4="
   },
   {
     "pname": "System.Security.Permissions",
@@ -571,28 +556,28 @@
   },
   {
     "pname": "System.ServiceProcess.ServiceController",
-    "version": "9.0.22",
-    "hash": "sha256-72cgfWOpCfbK8QBJiOygoOgKrEfX6bFYLZYCwQoqGag="
+    "version": "10.0.15",
+    "hash": "sha256-Jde8zRFHwc0JCaLux9oNsNaDlT0XMHA8xR2pukQAr74="
   },
   {
     "pname": "System.Text.Encoding.CodePages",
-    "version": "9.0.22",
-    "hash": "sha256-nZdHWQafYoovVJOmRVlOs7dsSxrntoIzTg6mSR2dit8="
+    "version": "10.0.15",
+    "hash": "sha256-T7LDcoq0XcjCdZzxDXE8ALF304j7d8YhAqQXEUREv0I="
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "8.0.0",
-    "hash": "sha256-IUQkQkV9po1LC0QsqrilqwNzPvnc+4eVvq+hCvq8fvE="
+    "version": "10.0.15",
+    "hash": "sha256-U2oDwUCJwX4MUt0+m2fHz5PQxfc7JTANpKQjyPm3+4k="
   },
   {
     "pname": "System.Text.Encodings.Web",
-    "version": "9.0.22",
-    "hash": "sha256-Mc5jcOqWRLtxEhV07dhs4tQZIfcBxLLvqqz67oOcKAo="
+    "version": "8.0.0",
+    "hash": "sha256-IUQkQkV9po1LC0QsqrilqwNzPvnc+4eVvq+hCvq8fvE="
   },
   {
     "pname": "System.Text.Json",
-    "version": "9.0.22",
-    "hash": "sha256-iKe+BNorwWQ3YfxP4r60P4sJTvlpSSstU/DUcCSQPJE="
+    "version": "10.0.15",
+    "hash": "sha256-b/CdZmWEFxjtE9aQdPbMRHC1TUlRcx3OtAkfJRjviJA="
   },
   {
     "pname": "System.Threading.Tasks.Extensions",
@@ -604,6 +589,11 @@
     "version": "4.5.4",
     "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="
   },
+  {
+    "pname": "System.Threading.Tasks.Extensions",
+    "version": "4.6.3",
+    "hash": "sha256-GrySx1F6Ah6tfnnQt/PHC+dbzg+sfP47OOFX0yJF/xo="
+  },
   {
     "pname": "System.Windows.Extensions",
     "version": "6.0.0",
diff --git a/pkgs/by-name/ja/jackett/package.nix b/pkgs/by-name/ja/jackett/package.nix
index 9374e2df859b..822d3c031954 100644
--- a/pkgs/by-name/ja/jackett/package.nix
+++ b/pkgs/by-name/ja/jackett/package.nix
@@ -12,29 +12,29 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "jackett";
-  version = "0.24.3036";
+  version = "0.25.39";
 
   src = fetchFromGitHub {
     owner = "jackett";
     repo = "jackett";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D7OAVLifzDDZxdU+CnHAvAAW+esPw8zOJpJZmSl3cYg=";
+    hash = "sha256-PGUyxMjCsNqUWFd4ME/aUpLHWO9f8gd9QZhHSQDRFXk=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
   nugetDeps = ./deps.json;
 
-  dotnet-runtime = dotnetCorePackages.aspnetcore_9_0;
-  dotnet-sdk = dotnetCorePackages.sdk_9_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
 
   dotnetInstallFlags = [
     "--framework"
-    "net9.0"
+    "net10.0"
   ];
 
   postPatch = ''
     substituteInPlace ${finalAttrs.projectFile} ${finalAttrs.testProjectFile} \
-      --replace-fail '<TargetFrameworks>net9.0;net471</' '<TargetFrameworks>net9.0</'
+      --replace-fail '<TargetFrameworks>net10.0;net471</' '<TargetFrameworks>net10.0</'
   '';
 
   runtimeDeps = [ openssl ];
