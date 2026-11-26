From: "MashyBasker" <MashyBasker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.gql-4.0.0: fails to build due to tests
Date: Thu, 26 Nov 2026 09:05:47 +0000
Message-ID: <593343.c7187413653@nixpkgs.nixlore.dev>
In-Reply-To: <593343@nixpkgs.nixlore.dev>
References: <593343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593343#issuecomment-7187413653
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @uzytkownik, I just tried running the build myself and it worked for me.

command used:
```
nix-build -A python313Packages.gql
```

Test run logs:

```
tests/custom_scalars/test_datetime.py ......                             [  0%]
tests/custom_scalars/test_enum_colors.py ............                    [  2%]
tests/custom_scalars/test_json.py ......                                 [  3%]
tests/custom_scalars/test_money.py .............................         [  7%]
tests/custom_scalars/test_parse_results.py .                             [  7%]
tests/nested_input/test_nested_input.py ...                              [  7%]
tests/regressions/issue_447_dsl_missing_directives/test_dsl_directives.py . [  8%]
                                                                         [  8%]
tests/starwars/test_dsl.py ............................................. [ 14%]
.............                                                            [ 16%]
tests/starwars/test_introspection.py .                                   [ 16%]
tests/starwars/test_parse_results.py .........                           [ 17%]
tests/starwars/test_query.py ...............                             [ 19%]
tests/starwars/test_subscription.py ...                                  [ 20%]
tests/starwars/test_validation.py ...................................... [ 25%]
.............                                                            [ 27%]
tests/test_aiohttp.py .................................................. [ 34%]
...                                                                      [ 34%]
tests/test_aiohttp_batch.py ..................                           [ 37%]
tests/test_aiohttp_websocket_exceptions.py .....................         [ 40%]
tests/test_aiohttp_websocket_graphqlws_exceptions.py ..................  [ 42%]
tests/test_aiohttp_websocket_graphqlws_subscription.py ................. [ 45%]
.                                                                        [ 45%]
tests/test_aiohttp_websocket_query.py .........................          [ 48%]
tests/test_aiohttp_websocket_subscription.py .....................       [ 51%]
tests/test_appsync_auth.py .........                                     [ 52%]
tests/test_appsync_http.py .                                             [ 53%]
tests/test_appsync_websockets.py ..........                              [ 54%]
tests/test_async_client_validation.py ..........                         [ 55%]
tests/test_cli.py ....................................                   [ 60%]
tests/test_client.py ......                                              [ 61%]
tests/test_graphql_request.py ...                                        [ 62%]
tests/test_graphqlws_exceptions.py ..................                    [ 64%]
tests/test_graphqlws_subscription.py ..................                  [ 67%]
tests/test_httpx.py .........................                            [ 70%]
tests/test_httpx_async.py ..........................................     [ 76%]
tests/test_httpx_batch.py ................                               [ 78%]
tests/test_phoenix_channel_exceptions.py ...........................     [ 82%]
tests/test_phoenix_channel_query.py .....                                [ 83%]
tests/test_phoenix_channel_subscription.py ....                          [ 83%]
tests/test_requests.py ...........................                       [ 87%]
tests/test_requests_batch.py ...................                         [ 90%]
tests/test_transport.py ....                                             [ 90%]
tests/test_transport_batch.py ....                                       [ 91%]
tests/test_websocket_exceptions.py .....................                 [ 94%]
tests/test_websocket_query.py ......................                     [ 97%]
tests/test_websocket_subscription.py ................                    [ 99%]
tests/test_websockets_adapter.py ..                                      [100%]

===================== 714 passed, 32 deselected in 17.91s ======================
```
system: `x86_64-linux`
host os: `Linux nixos 6.12.63 #1-NixOS`


Could you please confirm if this is the command you used? If not, then please share the command you used for the build.
