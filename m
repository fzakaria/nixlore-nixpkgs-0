From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: redisinsight (FLAKE)
Date: Fri, 16 Oct 2026 21:25:35 +0000
Message-ID: <574989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574989
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build locally and stochastically it may fail.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

https://gist.github.com/jadewilk/2322dd55e7df3231d3d98965b1796f37
```console
    responseType: [32m'text'[39m,
    method: [32m'get'[39m,
    url: [32m'https://raw.githubusercontent.com/RedisGears/RedisGears/v1.2.5/commands.json'[39m,
    allowAbsoluteUrls: [33mtrue[39m,
    data: [90mundefined[39m
  },
  request: [36m<ref *1>[39m Writable {
    _events: {
      close: [90mundefined[39m,
      error: [36m[Function: handleRequestError][39m,
      prefinish: [90mundefined[39m,
      finish: [90mundefined[39m,
      drain: [90mundefined[39m,
      response: [36m[Function: handleResponse][39m,
      socket: [
        [36m[Function: handleRequestSocket][39m,
        [36m[Function: destroyOnTimeout][39m,
        [32mSymbol(events.emitting)[39m: [33m0[39m
      ],
      abort: [90mundefined[39m
    },
    _writableState: WritableState {
      highWaterMark: [33m65536[39m,
      length: [33m0[39m,
      corked: [33m0[39m,
      onwrite: [36m[Function (anonymous)][39m,
      writelen: [33m0[39m,
      bufferedIndex: [33m0[39m,
      pendingcb: [33m0[39m,
      [32mSymbol(kState)[39m: [33m17581054[39m,
      [32mSymbol(kBufferedValue)[39m: [1mnull[22m,
      [32mSymbol(kErroredValue)[39m: Error: getaddrinfo EAI_AGAIN raw.githubusercontent.com
      [90m    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26)[39m {
        errno: [33m-3001[39m,
        code: [32m'EAI_AGAIN'[39m,
        syscall: [32m'getaddrinfo'[39m,
        hostname: [32m'raw.githubusercontent.com'[39m
      }
    },
    _maxListeners: [90mundefined[39m,
    _options: {
      maxRedirects: [33m21[39m,
      maxBodyLength: [33mInfinity[39m,
      protocol: [32m'https:'[39m,
      path: [32m'/RedisGears/RedisGears/v1.2.5/commands.json'[39m,
      method: [32m'GET'[39m,
      headers: [Object: null prototype] {
        Accept: [32m'application/json, text/plain, */*'[39m,
        [32m'User-Agent'[39m: [32m'axios/1.16.0'[39m,
        [32m'Accept-Encoding'[39m: [32m'gzip, compress, deflate, br'[39m
      },
      agents: {
        http: [90mundefined[39m,
        https: [90mundefined[39m
      },
      auth: [90mundefined[39m,
      family: [90mundefined[39m,
      beforeRedirect: [36m[Function: dispatchBeforeRedirect][39m,
      beforeRedirects: [Object: null prototype] {
        proxy: [36m[Function: beforeRedirect][39m
      },
      http2Options: [90mundefined[39m,
      hostname: [32m'raw.githubusercontent.com'[39m,
      port: [32m''[39m,
      agent: [90mundefined[39m,
      insecureHTTPParser: [33mfalse[39m,
      nativeProtocols: {
        [32m'http:'[39m: {
          _connectionListener: [36m[Function: connectionListener][39m,
          METHODS: [
            [32m'ACL'[39m,
            [32m'BIND'[39m,
            [32m'CHECKOUT'[39m,
            [32m'CONNECT'[39m,
            [32m'COPY'[39m,
            [32m'DELETE'[39m,
            [32m'GET'[39m,
            [32m'HEAD'[39m,
            [32m'LINK'[39m,
            [32m'LOCK'[39m,
            [32m'M-SEARCH'[39m,
            [32m'MERGE'[39m,
            [32m'MKACTIVITY'[39m,
            [32m'MKCALENDAR'[39m,
            [32m'MKCOL'[39m,
            [32m'MOVE'[39m,
            [32m'NOTIFY'[39m,
            [32m'OPTIONS'[39m,
            [32m'PATCH'[39m,
            [32m'POST'[39m,
            [32m'PROPFIND'[39m,
            [32m'PROPPATCH'[39m,
            [32m'PURGE'[39m,
            [32m'PUT'[39m,
            [32m'QUERY'[39m,
            [32m'REBIND'[39m,
            [32m'REPORT'[39m,
            [32m'SEARCH'[39m,
            [32m'SOURCE'[39m,
            [32m'SUBSCRIBE'[39m,
            [32m'TRACE'[39m,
            [32m'UNBIND'[39m,
            [32m'UNLINK'[39m,
            [32m'UNLOCK'[39m,
            [32m'UNSUBSCRIBE'[39m
          ],
          STATUS_CODES: {
            [32m'100'[39m: [32m'Continue'[39m,
            [32m'101'[39m: [32m'Switching Protocols'[39m,
            [32m'102'[39m: [32m'Processing'[39m,
            [32m'103'[39m: [32m'Early Hints'[39m,
            [32m'200'[39m: [32m'OK'[39m,
            [32m'201'[39m: [32m'Created'[39m,
            [32m'202'[39m: [32m'Accepted'[39m,
            [32m'203'[39m: [32m'Non-Authoritative Information'[39m,
            [32m'204'[39m: [32m'No Content'[39m,
            [32m'205'[39m: [32m'Reset Content'[39m,
            [32m'206'[39m: [32m'Partial Content'[39m,
            [32m'207'[39m: [32m'Multi-Status'[39m,
            [32m'208'[39m: [32m'Already Reported'[39m,
            [32m'226'[39m: [32m'IM Used'[39m,
            [32m'300'[39m: [32m'Multiple Choices'[39m,
            [32m'301'[39m: [32m'Moved Permanently'[39m,
            [32m'302'[39m: [32m'Found'[39m,
            [32m'303'[39m: [32m'See Other'[39m,
            [32m'304'[39m: [32m'Not Modified'[39m,
            [32m'305'[39m: [32m'Use Proxy'[39m,
            [32m'307'[39m: [32m'Temporary Redirect'[39m,
            [32m'308'[39m: [32m'Permanent Redirect'[39m,
            [32m'400'[39m: [32m'Bad Request'[39m,
            [32m'401'[39m: [32m'Unauthorized'[39m,
            [32m'402'[39m: [32m'Payment Required'[39m,
            [32m'403'[39m: [32m'Forbidden'[39m,
            [32m'404'[39m: [32m'Not Found'[39m,
            [32m'405'[39m: [32m'Method Not Allowed'[39m,
            [32m'406'[39m: [32m'Not Acceptable'[39m,
            [32m'407'[39m: [32m'Proxy Authentication Required'[39m,
            [32m'408'[39m: [32m'Request Timeout'[39m,
            [32m'409'[39m: [32m'Conflict'[39m,
            [32m'410'[39m: [32m'Gone'[39m,
            [32m'411'[39m: [32m'Length Required'[39m,
            [32m'412'[39m: [32m'Precondition Failed'[39m,
            [32m'413'[39m: [32m'Payload Too Large'[39m,
            [32m'414'[39m: [32m'URI Too Long'[39m,
            [32m'415'[39m: [32m'Unsupported Media Type'[39m,
            [32m'416'[39m: [32m'Range Not Satisfiable'[39m,
            [32m'417'[39m: [32m'Expectation Failed'[39m,
            [32m'418'[39m: [32m"I'm a Teapot"[39m,
            [32m'421'[39m: [32m'Misdirected Request'[39m,
            [32m'422'[39m: [32m'Unprocessable Entity'[39m,
            [32m'423'[39m: [32m'Locked'[39m,
            [32m'424'[39m: [32m'Failed Dependency'[39m,
            [32m'425'[39m: [32m'Too Early'[39m,
            [32m'426'[39m: [32m'Upgrade Required'[39m,
            [32m'428'[39m: [32m'Precondition Required'[39m,
            [32m'429'[39m: [32m'Too Many Requests'[39m,
            [32m'431'[39m: [32m'Request Header Fields Too Large'[39m,
            [32m'451'[39m: [32m'Unavailable For Legal Reasons'[39m,
            [32m'500'[39m: [32m'Internal Server Error'[39m,
            [32m'501'[39m: [32m'Not Implemented'[39m,
            [32m'502'[39m: [32m'Bad Gateway'[39m,
            [32m'503'[39m: [32m'Service Unavailable'[39m,
            [32m'504'[39m: [32m'Gateway Timeout'[39m,
            [32m'505'[39m: [32m'HTTP Version Not Supported'[39m,
            [32m'506'[39m: [32m'Variant Also Negotiates'[39m,
            [32m'507'[39m: [32m'Insufficient Storage'[39m,
            [32m'508'[39m: [32m'Loop Detected'[39m,
            [32m'509'[39m: [32m'Bandwidth Limit Exceeded'[39m,
            [32m'510'[39m: [32m'Not Extended'[39m,
            [32m'511'[39m: [32m'Network Authentication Required'[39m
          },
          Agent: [Function: Agent] {
            defaultMaxSockets: [33mInfinity[39m
          },
          ClientRequest: [36m[Function: ClientRequest][39m,
          IncomingMessage: [36m[Function: IncomingMessage][39m,
          OutgoingMessage: [36m[Function: OutgoingMessage][39m,
          Server: [36m[Function: Server][39m,
          ServerResponse: [36m[Function: ServerResponse][39m,
          createServer: [36m[Function: createServer][39m,
          validateHeaderName: [Function: validateHeaderName] {
            withoutStackTrace: [36m[Function (anonymous)][39m
          },
          validateHeaderValue: [Function: validateHeaderValue] {
            withoutStackTrace: [36m[Function (anonymous)][39m
          },
          get: [36m[Function: get][39m,
          request: [36m[Function: request][39m,
          setMaxIdleHTTPParsers: [36m[Function: setMaxIdleHTTPParsers][39m,
          setGlobalProxyFromEnv: [36m[Function: setGlobalProxyFromEnv][39m,
          maxHeaderSize: [36m[Getter][39m,
          globalAgent: [36m[Getter/Setter][39m,
          WebSocket: [36m[Getter][39m,
          CloseEvent: [36m[Getter][39m,
          MessageEvent: [36m[Getter][39m
        },
        [32m'https:'[39m: {
          Agent: [36m[Function: Agent][39m,
          globalAgent: Agent {
            _events: [36m[Object: null prototype][39m,
            _eventsCount: [33m2[39m,
            _maxListeners: [90mundefined[39m,
            options: [36m[Object: null prototype][39m,
            defaultPort: [33m443[39m,
            protocol: [32m'https:'[39m,
            requests: [Object: null prototype] {},
            sockets: [36m[Object: null prototype][39m,
            freeSockets: [Object: null prototype] {},
            keepAliveMsecs: [33m1000[39m,
            keepAlive: [33mtrue[39m,
            maxSockets: [33mInfinity[39m,
            maxFreeSockets: [33m256[39m,
            scheduling: [32m'lifo'[39m,
            maxTotalSockets: [33mInfinity[39m,
            totalSocketCount: [33m21[39m,
            agentKeepAliveTimeoutBuffer: [33m1000[39m,
            maxCachedSessions: [33m100[39m,
            _sessionCache: [36m[Object][39m,
            [32mSymbol(shapeMode)[39m: [33mfalse[39m,
            [32mSymbol(kCapture)[39m: [33mfalse[39m
          },
          Server: [36m[Function: Server][39m,
          createServer: [36m[Function: createServer][39m,
          get: [36m[Function: get][39m,
          request: [36m[Function: request][39m
        }
      },
      sensitiveHeaders: [],
      pathname: [32m'/RedisGears/RedisGears/v1.2.5/commands.json'[39m
    },
    _ended: [33mtrue[39m,
    _ending: [33mtrue[39m,
    _redirectCount: [33m0[39m,
    _redirects: [],
    _requestBodyLength: [33m0[39m,
    _requestBodyBuffers: [],
    _eventsCount: [33m3[39m,
    _onNativeResponse: [36m[Function (anonymous)][39m,
    _headerFilter: [31m/^(?:Authorization|Proxy-Authorization|Cookie)$/i[39m,
    _currentRequest: [36m<ref *2>[39m ClientRequest {
      _events: [Object: null prototype] {
        response: [Function: wrapper] {
          listener: [36m[Function (anonymous)][39m
        },
        error: [36m[Function: noop][39m
      },
      _eventsCount: [33m2[39m,
      _maxListeners: [90mundefined[39m,
      outputData: [],
      outputSize: [33m0[39m,
      writable: [33mtrue[39m,
      destroyed: [33mtrue[39m,
      _last: [33mtrue[39m,
      chunkedEncoding: [33mfalse[39m,
      shouldKeepAlive: [33mtrue[39m,
      maxRequestsOnConnectionReached: [33mfalse[39m,
      _defaultKeepAlive: [33mtrue[39m,
      useChunkedEncodingByDefault: [33mfalse[39m,
      sendDate: [33mfalse[39m,
      _removedConnection: [33mfalse[39m,
      _removedContLen: [33mfalse[39m,
      _removedTE: [33mfalse[39m,
      strictContentLength: [33mfalse[39m,
      _contentLength: [33m0[39m,
      _hasBody: [33mtrue[39m,
      _trailer: [32m''[39m,
      finished: [33mtrue[39m,
      _headerSent: [33mtrue[39m,
      _closed: [33mfalse[39m,
      _header: [32m'GET /RedisGears/RedisGears/v1.2.5/commands.json HTTP/1.1\r\nAccept: application/json, text/plain, */*\r\nUser-Agent: axios/1.16.0\r\nAccept-Encoding: gzip, compress, deflate, br\r\nHost: raw.githubusercontent.com\r\nConnection: keep-alive\r\n\r\n'[39m,
      _keepAliveTimeout: [33m0[39m,
      _onPendingData: [36m[Function: nop][39m,
      agent: Agent {
        _events: [Object: null prototype] {
          free: [36m[Function (anonymous)][39m,
          newListener: [36m[Function: maybeEnableKeylog][39m
        },
        _eventsCount: [33m2[39m,
        _maxListeners: [90mundefined[39m,
        options: [Object: null prototype] {
          keepAlive: [33mtrue[39m,
          scheduling: [32m'lifo'[39m,
          timeout: [33m5000[39m,
          proxyEnv: [90mundefined[39m,
          defaultPort: [33m443[39m,
          protocol: [32m'https:'[39m,
          noDelay: [33mtrue[39m,
          path: [1mnull[22m
        },
        defaultPort: [33m443[39m,
        protocol: [32m'https:'[39m,
        requests: [Object: null prototype] {},
        sockets: [Object: null prototype] {
          [32m'raw.githubusercontent.com:443:::::::::::::::::::::'[39m: [
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m,
            [36m[TLSSocket][39m
          ]
        },
        freeSockets: [Object: null prototype] {},
        keepAliveMsecs: [33m1000[39m,
        keepAlive: [33mtrue[39m,
        maxSockets: [33mInfinity[39m,
        maxFreeSockets: [33m256[39m,
        scheduling: [32m'lifo'[39m,
        maxTotalSockets: [33mInfinity[39m,
        totalSocketCount: [33m21[39m,
        agentKeepAliveTimeoutBuffer: [33m1000[39m,
        maxCachedSessions: [33m100[39m,
        _sessionCache: {
          map: {},
          list: []
        },
        [32mSymbol(shapeMode)[39m: [33mfalse[39m,
        [32mSymbol(kCapture)[39m: [33mfalse[39m
      },
      socketPath: [90mundefined[39m,
      method: [32m'GET'[39m,
      maxHeaderSize: [90mundefined[39m,
      insecureHTTPParser: [33mfalse[39m,
      httpValidation: [90mundefined[39m,
      joinDuplicateHeaders: [90mundefined[39m,
      _ended: [33mfalse[39m,
      res: [1mnull[22m,
      aborted: [33mfalse[39m,
      timeoutCb: [36m[Function: emitRequestTimeout][39m,
      upgradeOrConnect: [33mfalse[39m,
      parser: [1mnull[22m,
      maxHeadersCount: [1mnull[22m,
      reusedSocket: [33mfalse[39m,
      host: [32m'raw.githubusercontent.com'[39m,
      protocol: [32m'https:'[39m,
      _redirectable: [36m[Circular *1][39m,
      [32mSymbol(shapeMode)[39m: [33mfalse[39m,
      [32mSymbol(kCapture)[39m: [33mfalse[39m,
      [32mSymbol(kBytesWritten)[39m: [33m0[39m,
      [32mSymbol(kNeedDrain)[39m: [33mfalse[39m,
      [32mSymbol(corked)[39m: [33m0[39m,
      [32mSymbol(kChunkedBuffer)[39m: [],
      [32mSymbol(kChunkedLength)[39m: [33m0[39m,
      [32mSymbol(kSocket)[39m: [36m<ref *3>[39m TLSSocket {
        _tlsOptions: {
          allowHalfOpen: [90mundefined[39m,
          pipe: [33mfalse[39m,
          secureContext: SecureContext {
            context: SecureContext {}
          },
          isServer: [33mfalse[39m,
          requestCert: [33mtrue[39m,
          rejectUnauthorized: [33mtrue[39m,
          session: [90mundefined[39m,
          ALPNProtocols: [90mundefined[39m,
          requestOCSP: [90mundefined[39m,
          enableTrace: [90mundefined[39m,
          pskCallback: [90mundefined[39m,
          highWaterMark: [90mundefined[39m,
          onread: [90mundefined[39m,
          signal: [90mundefined[39m,
          noDelay: [33mtrue[39m,
          keepAlive: [33mtrue[39m,
          keepAliveInitialDelay: [33m1000[39m
        },
        _secureEstablished: [33mfalse[39m,
        _securePending: [33mfalse[39m,
        _newSessionPending: [33mfalse[39m,
        _controlReleased: [33mtrue[39m,
        secureConnecting: [33mtrue[39m,
        _SNICallback: [1mnull[22m,
        servername: [1mnull[22m,
        alpnProtocol: [1mnull[22m,
        authorized: [33mfalse[39m,
        authorizationError: [1mnull[22m,
        encrypted: [33mtrue[39m,
        _events: [Object: null prototype] {
          close: [
            [36m[Function: onSocketCloseDestroySSL][39m,
            [36m[Function][39m,
            [36m[Function: onClose][39m,
            [36m[Function: socketCloseListener][39m,
            [36m[Function][39m,
            [32mSymbol(events.emitting)[39m: [33m0[39m
          ],
          end: [
            [36m[Function: onConnectEnd][39m,
            [36m[Function: onReadableStreamEnd][39m,
            [32mSymbol(events.emitting)[39m: [33m0[39m
          ],
          error: [
            [36m[Function: socketErrorListener][39m,
            [36m[Function: handleSocketError][39m,
            [32mSymbol(events.emitting)[39m: [33m0[39m
          ],
          newListener: [36m[Function: keylogNewListener][39m,
          connect: [
            [36m[Function][39m,
            [36m[Function][39m,
            [36m[Function][39m,
            [32mSymbol(events.emitting)[39m: [33m0[39m
          ],
          secure: [36m[Function: onConnectSecure][39m,
          session: [36m[Function (anonymous)][39m,
          free: [36m[Function: onFree][39m,
          timeout: [
            [36m[Function: onTimeout][39m,
            [36m[Function][39m,
            [36m[Function (anonymous)][39m,
            [32mSymbol(events.emitting)[39m: [33m0[39m
          ],
          agentRemove: [36m[Function: onRemove][39m,
          data: [90mundefined[39m,
          drain: [36m[Function: ondrain][39m
        },
        _eventsCount: [33m11[39m,
        connecting: [33mfalse[39m,
        _hadError: [33mtrue[39m,
        _parent: [1mnull[22m,
        _host: [32m'raw.githubusercontent.com'[39m,
        _closeAfterHandlingError: [33mfalse[39m,
        _readableState: ReadableState {
          highWaterMark: [33m65536[39m,
          buffer: [],
          bufferIndex: [33m0[39m,
          length: [33m0[39m,
          pipes: [],
          awaitDrainWriters: [1mnull[22m,
          [32mSymbol(kState)[39m: [33m59779574[39m,
          [32mSymbol(kErroredValue)[39m: Error: getaddrinfo EAI_AGAIN raw.githubusercontent.com
          [90m    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26)[39m {
            errno: [33m-3001[39m,
            code: [32m'EAI_AGAIN'[39m,
            syscall: [32m'getaddrinfo'[39m,
            hostname: [32m'raw.githubusercontent.com'[39m
          }
        },
        _writableState: WritableState {
          highWaterMark: [33m65536[39m,
          length: [33m232[39m,
          corked: [33m0[39m,
          onwrite: [36m[Function (anonymous)][39m,
          writelen: [33m232[39m,
          bufferedIndex: [33m0[39m,
          pendingcb: [33m1[39m,
          [32mSymbol(kState)[39m: [33m118260214[39m,
          [32mSymbol(kBufferedValue)[39m: [1mnull[22m,
          [32mSymbol(kWriteCbValue)[39m: [36m[Function: bound onFinish][39m,
          [32mSymbol(kErroredValue)[39m: Error: getaddrinfo EAI_AGAIN raw.githubusercontent.com
          [90m    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26)[39m {
            errno: [33m-3001[39m,
            code: [32m'EAI_AGAIN'[39m,
            syscall: [32m'getaddrinfo'[39m,
            hostname: [32m'raw.githubusercontent.com'[39m
          }
        },
        allowHalfOpen: [33mfalse[39m,
        _maxListeners: [90mundefined[39m,
        _sockname: [1mnull[22m,
        _pendingData: [32m'GET /RedisGears/RedisGears/v1.2.5/commands.json HTTP/1.1\r\nAccept: application/json, text/plain, */*\r\nUser-Agent: axios/1.16.0\r\nAccept-Encoding: gzip, compress, deflate, br\r\nHost: raw.githubusercontent.com\r\nConnection: keep-alive\r\n\r\n'[39m,
        _pendingEncoding: [32m'latin1'[39m,
        server: [90mundefined[39m,
        _server: [1mnull[22m,
        ssl: [1mnull[22m,
        _requestCert: [33mtrue[39m,
        _rejectUnauthorized: [33mtrue[39m,
        timeout: [33m0[39m,
        _httpMessage: [36m[Circular *2][39m,
        parser: [1mnull[22m,
        [32mSymbol(alpncallback)[39m: [1mnull[22m,
        [32mSymbol(res)[39m: TLSWrap {
          _parent: TCP {
            reading: [36m[Getter/Setter][39m,
            onconnection: [1mnull[22m,
            [32mSymbol(owner_symbol)[39m: [36m[Circular *3][39m,
            [32mSymbol(handle_onclose)[39m: [36m[Function: done][39m
          },
          _parentWrap: [1mnull[22m,
          _secureContext: SecureContext {
            context: SecureContext {}
          },
          reading: [33mfalse[39m,
          onkeylog: [36m[Function: onkeylog][39m,
          onhandshakestart: [36m[Function: noop][39m,
          onhandshakedone: [36m[Function (anonymous)][39m,
          onocspresponse: [36m[Function: onocspresponse][39m,
          onnewsession: [36m[Function: onnewsessionclient][39m,
          onerror: [36m[Function: onerror][39m,
          [32mSymbol(owner_symbol)[39m: [36m[Circular *3][39m
        },
        [32mSymbol(verified)[39m: [33mfalse[39m,
        [32mSymbol(pendingSession)[39m: [1mnull[22m,
        [32mSymbol(async_id_symbol)[39m: [33m128[39m,
        [32mSymbol(kHandle)[39m: [1mnull[22m,
        [32mSymbol(lastWriteQueueSize)[39m: [33m0[39m,
        [32mSymbol(timeout)[39m: Timeout {
          _idleTimeout: [33m-1[39m,
          _idlePrev: [1mnull[22m,
          _idleNext: [1mnull[22m,
          _idleStart: [33m3712[39m,
          _onTimeout: [90mundefined[39m,
          _timerArgs: [90mundefined[39m,
          _repeat: [1mnull[22m,
          _destroyed: [33mtrue[39m,
          [32mSymbol(refed)[39m: [33mfalse[39m,
          [32mSymbol(kHasPrimitive)[39m: [33mfalse[39m,
          [32mSymbol(asyncId)[39m: [33m130[39m,
          [32mSymbol(triggerId)[39m: [33m0[39m,
          [32mSymbol(kAsyncContextFrame)[39m: [90mundefined[39m
        },
        [32mSymbol(kBuffer)[39m: [1mnull[22m,
        [32mSymbol(kBufferCb)[39m: [1mnull[22m,
        [32mSymbol(kBufferGen)[39m: [1mnull[22m,
        [32mSymbol(shapeMode)[39m: [33mtrue[39m,
        [32mSymbol(kCapture)[39m: [33mfalse[39m,
        [32mSymbol(kSetNoDelay)[39m: [33mtrue[39m,
        [32mSymbol(kSetKeepAlive)[39m: [33mtrue[39m,
        [32mSymbol(kSetKeepAliveInitialDelay)[39m: [33m60[39m,
        [32mSymbol(kSetTOS)[39m: [90mundefined[39m,
        [32mSymbol(kBytesRead)[39m: [33m0[39m,
        [32mSymbol(kBytesWritten)[39m: [33m0[39m,
        [32mSymbol(connect-options)[39m: {
          rejectUnauthorized: [33mtrue[39m,
          ciphers: [32m'TLS_AES_256_GCM_SHA384:TLS_CHACHA20_POLY1305_SHA256:TLS_AES_128_GCM_SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-AES256-GCM-SHA384:DHE-RSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-SHA256:DHE-RSA-AES128-SHA256:ECDHE-RSA-AES256-SHA384:DHE-RSA-AES256-SHA384:ECDHE-RSA-AES256-SHA256:DHE-RSA-AES256-SHA256:HIGH:!aNULL:!eNULL:!EXPORT:!DES:!RC4:!MD5:!PSK:!SRP:!CAMELLIA'[39m,
          checkServerIdentity: [36m[Function: checkServerIdentity][39m,
          minDHSize: [33m1024[39m,
          maxRedirects: [33m21[39m,
          maxBodyLength: [33mInfinity[39m,
          protocol: [32m'https:'[39m,
          path: [1mnull[22m,
          method: [32m'GET'[39m,
          headers: [Object: null prototype] {
            Accept: [32m'application/json, text/plain, */*'[39m,
            [32m'User-Agent'[39m: [32m'axios/1.16.0'[39m,
            [32m'Accept-Encoding'[39m: [32m'gzip, compress, deflate, br'[39m
          },
          agents: {
            http: [90mundefined[39m,
            https: [90mundefined[39m
          },
          auth: [90mundefined[39m,
          family: [90mundefined[39m,
          beforeRedirect: [36m[Function: dispatchBeforeRedirect][39m,
          beforeRedirects: [Object: null prototype] {
            proxy: [36m[Function: beforeRedirect][39m
          },
          http2Options: [90mundefined[39m,
          hostname: [32m'raw.githubusercontent.com'[39m,
          port: [33m443[39m,
          agent: [90mundefined[39m,
          insecureHTTPParser: [33mfalse[39m,
          nativeProtocols: {
            [32m'http:'[39m: [36m[Object][39m,
            [32m'https:'[39m: [36m[Object][39m
          },
          sensitiveHeaders: [],
          pathname: [32m'/RedisGears/RedisGears/v1.2.5/commands.json'[39m,
          _defaultAgent: Agent {
            _events: [36m[Object: null prototype][39m,
            _eventsCount: [33m2[39m,
            _maxListeners: [90mundefined[39m,
            options: [36m[Object: null prototype][39m,
            defaultPort: [33m443[39m,
            protocol: [32m'https:'[39m,
            requests: [Object: null prototype] {},
            sockets: [36m[Object: null prototype][39m,
            freeSockets: [Object: null prototype] {},
            keepAliveMsecs: [33m1000[39m,
            keepAlive: [33mtrue[39m,
            maxSockets: [33mInfinity[39m,
            maxFreeSockets: [33m256[39m,
            scheduling: [32m'lifo'[39m,
            maxTotalSockets: [33mInfinity[39m,
            totalSocketCount: [33m21[39m,
            agentKeepAliveTimeoutBuffer: [33m1000[39m,
            maxCachedSessions: [33m100[39m,
            _sessionCache: [36m[Object][39m,
            [32mSymbol(shapeMode)[39m: [33mfalse[39m,
            [32mSymbol(kCapture)[39m: [33mfalse[39m
          },
          host: [32m'raw.githubusercontent.com'[39m,
          keepAlive: [33mtrue[39m,
          scheduling: [32m'lifo'[39m,
          timeout: [33m5000[39m,
          proxyEnv: [90mundefined[39m,
          defaultPort: [33m443[39m,
          noDelay: [33mtrue[39m,
          servername: [32m'raw.githubusercontent.com'[39m,
          _agentKey: [32m'raw.githubusercontent.com:443:::::::::::::::::::::'[39m,
          encoding: [1mnull[22m,
          keepAliveInitialDelay: [33m1000[39m,
          session: [90mundefined[39m
        },
        [32mSymbol(kSetKeepAliveInterval)[39m: [90mundefined[39m,
        [32mSymbol(kSetKeepAliveCount)[39m: [90mundefined[39m,
        [32mSymbol(axios.http.socketListener)[39m: [33mtrue[39m,
        [32mSymbol(axios.http.currentReq)[39m: [1mnull[22m
      },
      [32mSymbol(kOutHeaders)[39m: [Object: null prototype] {
        accept: [
          [32m'Accept'[39m,
          [32m'application/json, text/plain, */*'[39m
        ],
        [32m'user-agent'[39m: [
          [32m'User-Agent'[39m,
          [32m'axios/1.16.0'[39m
        ],
        [32m'accept-encoding'[39m: [
          [32m'Accept-Encoding'[39m,
          [32m'gzip, compress, deflate, br'[39m
        ],
        host: [
          [32m'Host'[39m,
          [32m'raw.githubusercontent.com'[39m
        ]
      },
      [32mSymbol(errored)[39m: [1mnull[22m,
      [32mSymbol(kWritableFinished)[39m: [33mfalse[39m,
      [32mSymbol(kEndCallbacks)[39m: [1mnull[22m,
      [32mSymbol(kFlushError)[39m: [1mnull[22m,
      [32mSymbol(kHighWaterMark)[39m: [33m65536[39m,
      [32mSymbol(kRejectNonStandardBodyWrites)[39m: [33mfalse[39m,
      [32mSymbol(kPath)[39m: [32m'/RedisGears/RedisGears/v1.2.5/commands.json'[39m,
      [32mSymbol(kProxyRewrittenToAbsolute)[39m: [33mfalse[39m,
      [32mSymbol(kAuthority)[39m: [32m'raw.githubusercontent.com'[39m,
      [32mSymbol(kUniqueHeaders)[39m: [1mnull[22m,
      [32mSymbol(kError)[39m: Error: getaddrinfo EAI_AGAIN raw.githubusercontent.com
      [90m    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26)[39m {
        errno: [33m-3001[39m,
        code: [32m'EAI_AGAIN'[39m,
        syscall: [32m'getaddrinfo'[39m,
        hostname: [32m'raw.githubusercontent.com'[39m
      }
    },
    _currentUrl: [32m'https://raw.githubusercontent.com/RedisGears/RedisGears/v1.2.5/commands.json'[39m,
    _timeout: [1mnull[22m,
    [32mSymbol(shapeMode)[39m: [33mtrue[39m,
    [32mSymbol(kCapture)[39m: [33mfalse[39m
  },
  cause: Error: getaddrinfo EAI_AGAIN raw.githubusercontent.com
  [90m    at GetAddrInfoReqWrap.onlookupall [as oncomplete] (node:dns:123:26)[39m {
    errno: [33m-3001[39m,
    code: [32m'EAI_AGAIN'[39m,
    syscall: [32m'getaddrinfo'[39m,
    hostname: [32m'raw.githubusercontent.com'[39m
  }
}

  #  /nix/store/m0256z6rrjwmvxkbymm7a28n0nw2zll9-nodejs-slim-24.21.0/bin/node[3899]: void node::RemoveEnvironmentCleanupHook(v8::Isolate*, CleanupHook, void*) at ../../src/api/hooks.cc:142
  #  Assertion failed: (env) != nullptr
```
### Additional context

would love to search hydra for a build failure but it whitepage 500s on me when i search

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.11 (Zokor), 26.11.20261005.494ce7f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/hdzs6yqq5fr3rramspl0npkprdmz38cq-source`

### Notify maintainers

@tomasajt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/574989
